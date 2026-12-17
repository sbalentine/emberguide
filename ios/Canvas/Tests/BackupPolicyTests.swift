import XCTest

@testable import CanvasKit

final class BackupPolicyTests: XCTestCase {
  private func makePoint() -> RestorePoint {
    RestorePoint(
      SchoolSnapshot(
        origin: "https://private.invalid", student: Student(id: 7, name: "Demo"), courses: [],
        updated: Date()))
  }

  func testEnvelopeSerialization() throws {
    let point = makePoint()
    let envelope = BackupEnvelope(point)
    let data = try JSONEncoder().encode(envelope)
    let decoded = try JSONDecoder().decode(BackupEnvelope.self, from: data)
    XCTAssertEqual(decoded.schema, 1)
    XCTAssertEqual(decoded.workspace, envelope.workspace)
    XCTAssertEqual(decoded.point.id, point.id)
    XCTAssertEqual(try decoded.validated(for: envelope.workspace).id, point.id)
  }

  func testForeignWorkspaceRejected() throws {
    let envelope = BackupEnvelope(makePoint())
    XCTAssertThrowsError(try envelope.validated(for: "foreign-workspace"))
  }

  func testQueueDedup() throws {
    var queue = BackupQueue()
    let point = makePoint()
    try queue.enqueue(point)
    XCTAssertEqual(queue.pending.count, 1)
    try queue.enqueue(point)
    XCTAssertEqual(queue.pending.count, 1)
    try queue.enqueue(point, force: true)
    XCTAssertEqual(queue.pending.count, 1)
  }

  func testQueueCapacity() throws {
    var queue = BackupQueue()
    for _ in 0..<4 {
      try queue.enqueue(makePoint(), force: true)
    }
    XCTAssertEqual(queue.pending.count, 3)
  }

  func testPendingRestart() throws {
    var queue = BackupQueue()
    try queue.enqueue(makePoint())
    let data = try JSONEncoder().encode(queue)
    let restored = try JSONDecoder().decode(BackupQueue.self, from: data)
    XCTAssertEqual(restored.pending.count, 1)
    XCTAssertEqual(restored.pending.first?.point.id, queue.pending.first?.point.id)
  }

  func testRetention() {
    let base = Date()
    let versions = (0..<5).map {
      BackupVersion(id: "v\($0)", created: base.addingTimeInterval(TimeInterval($0)), count: $0)
    }
    XCTAssertEqual(BackupPolicy.expired(versions, keeping: 2), ["v0", "v1", "v2"])
  }

  func testTies() {
    let now = Date()
    let versions = [
      BackupVersion(id: "b", created: now, count: 1),
      BackupVersion(id: "a", created: now, count: 2),
      BackupVersion(id: "c", created: now, count: 3),
    ]
    XCTAssertEqual(BackupPolicy.expired(versions, keeping: 1), ["b", "c"])
  }

  func testKeepingAtLeastOne() {
    let now = Date()
    let versions = [
      BackupVersion(id: "a", created: now, count: 1),
      BackupVersion(id: "b", created: now.addingTimeInterval(1), count: 2),
    ]
    XCTAssertEqual(BackupPolicy.expired(versions, keeping: 0), ["a"])
  }

  func testUniqueExpiredIDs() {
    let now = Date()
    let versions = [
      BackupVersion(id: "a", created: now, count: 1),
      BackupVersion(id: "a", created: now, count: 2),
      BackupVersion(id: "b", created: now, count: 3),
      BackupVersion(id: "b", created: now, count: 4),
    ]
    XCTAssertEqual(BackupPolicy.expired(versions, keeping: 2), [])
    XCTAssertEqual(BackupPolicy.expired(versions, keeping: 1), ["b"])
  }
}
