import CloudKit
import XCTest

@testable import CanvasKit

final class WorkspaceTests: XCTestCase {
  func school() -> SchoolSnapshot {
    SchoolSnapshot(
      origin: "https://private.invalid", student: Student(id: 7, name: "Private Student"),
      courses: [], updated: Date())
  }
  func testMigrationRestartReinstallAndCredentialBoundary() throws {
    var snapshot = school()
    snapshot.localWork = [-7: LocalAssignment(id: -7, course: 11, title: "Math")]
    snapshot.schoolDates = ["2026-12-17": "Concert"]
    snapshot.classNames = [11: "English"]
    snapshot.hiddenIDs = [13]
    snapshot.scoreTarget = 92
    let point = RestorePoint(snapshot)
    let rows = try point.rows()
    XCTAssertEqual(rows.count, 5)
    var state = WorkspaceJournal()
    try state.capture(rows)
    let loaded = try JSONDecoder().decode(WorkspaceJournal.self, from: JSONEncoder().encode(state))
    XCTAssertEqual(loaded.pending, state.pending)
    XCTAssertEqual(loaded.pending.count, 5)
    var fresh = WorkspaceJournal()
    for edit in loaded.edits.values {
      let payload = try JSONEncoder().encode(edit)
      let copy = try JSONDecoder().decode(WorkspaceEdit.self, from: payload)
      let text = String(decoding: try XCTUnwrap(copy.value), as: UTF8.self)
      XCTAssertFalse(text.contains("private.invalid"))
      XCTAssertFalse(text.contains("Private Student"))
      fresh.edits[copy.id] = copy
    }
    let restored = try RestorePoint(school()).replacingRows(fresh.merged()).applying(to: school())
    XCTAssertEqual(try RestorePoint(restored).rows(), rows)
  }
  func testConcurrentAssignmentChangesAndRecovery() throws {
    var item = LocalAssignment(id: -1, course: 1, title: "Draft", score: 5)
    var data = school()
    func rows() throws -> WorkspaceRows {
      data.localWork = [-1: item]
      return try RestorePoint(data).rows()
    }
    var a = WorkspaceJournal()
    try a.capture(rows())
    var b = a
    item.title = "New"
    try a.capture(rows())
    item.title = "Draft"
    item.score = nil
    try b.capture(rows())
    a.edits.merge(b.edits) { first, _ in first }
    b.edits.merge(a.edits) { first, _ in first }
    XCTAssertEqual(try a.merged(), try b.merged())
    item.title = "New"
    let expected = try rows()
    XCTAssertEqual(try a.merged(), expected)
    a.baseline = expected
    let backup = RestorePoint(data)
    try a.capture([:])
    XCTAssertTrue(try a.merged().isEmpty)
    try a.capture(backup.rows())
    XCTAssertEqual(try a.merged(), expected)
  }
  func testRejectForeignFields() {
    XCTAssertThrowsError(try RestorePoint(school()).replacingRows(["token": Data("1".utf8)]))
  }
  func testInitialSignInResumesOnlyVerifiedAccount() {
    let user = CKRecord.ID(recordName: "user-A")
    let other = CKRecord.ID(recordName: "user-B")
    XCTAssertTrue(FamilyAccount.canResume(.signIn(currentUser: user), verified: "user-A"))
    XCTAssertFalse(FamilyAccount.canResume(.signIn(currentUser: other), verified: "user-A"))
    XCTAssertFalse(FamilyAccount.canResume(.signIn(currentUser: user), verified: nil))
    XCTAssertFalse(FamilyAccount.canResume(.signOut(previousUser: user), verified: "user-A"))
    XCTAssertFalse(FamilyAccount.canResume(.switchAccounts(previousUser: other, currentUser: user), verified: "user-A"))
  }
  func testCloudErrorsDiscloseOnlyActionableDetails() {
    let error = CKError(.invalidArguments, userInfo: [NSLocalizedDescriptionKey: "private record"])
    let reason = CloudIssue.message(CKError(.partialFailure, userInfo: [CKPartialErrorsByItemIDKey: ["row": error]]))
    XCTAssertTrue(reason?.contains("configuration") == true)
    XCTAssertFalse(reason?.contains("private record") == true)
    XCTAssertTrue(CloudIssue.message(CKError(.quotaExceeded))?.contains("full") == true)
  }
}
