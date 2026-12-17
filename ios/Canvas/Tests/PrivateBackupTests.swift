import XCTest

@testable import CanvasKit

private final class TestLogin: Vault {
  var login: Login?
  func load() throws -> Login? { login }
  func save(_ login: Login?) throws { self.login = login }
}

@MainActor private final class MemoryBackupCloud: BackupCloud {
  var user = "owner"
  var offline = false
  var failList = false
  var failAfterSave = false
  var onRead: (() -> Void)?
  var onSave: (() -> Void)?
  var records = [String: Data]()
  var deletions = [String]()
  var saved = [String]()

  func account() throws -> String {
    if offline { throw SyncIssue.offline }
    return user
  }
  func upload(_ envelope: BackupEnvelope, owner: String) throws {
    XCTAssertEqual(user, owner)
    let id = envelope.point.id.uuidString
    records[id] = try JSONEncoder().encode(envelope)
    saved.append(id)
    onSave?()
    if failAfterSave { throw SyncIssue.offline }
  }
  func list(workspace: String, owner: String) throws -> [BackupVersion] {
    XCTAssertEqual(user, owner)
    if failList { throw SyncIssue.offline }
    return try records.compactMap { key, data in
      let envelope = try JSONDecoder().decode(BackupEnvelope.self, from: data)
      guard envelope.workspace == workspace else { return nil }
      return BackupVersion(
        id: key, created: envelope.point.created, count: envelope.point.assignments)
    }.sorted { $0.created > $1.created }
  }
  func read(_ id: String, workspace: String, owner: String) throws -> RestorePoint {
    XCTAssertEqual(user, owner)
    onRead?()
    return try JSONDecoder().decode(BackupEnvelope.self, from: XCTUnwrap(records[id])).validated(
      for: workspace)
  }
  func prune(_ ids: [String], workspace: String, owner: String) {
    XCTAssertEqual(user, owner)
    deletions += ids
    for id in ids { records[id] = nil }
  }
}

final class PrivateBackupTests: XCTestCase {
  let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
  private let vault = TestLogin()
  private var store: PersonalStore {
    PersonalStore(vault: vault, folder: folder, transport: DirectTransport())
  }
  private let item = LocalAssignment(id: -1, course: 7, title: "Science journal")
  private func install(_ account: Int = 4, withWork: Bool = true) throws {
    let login = Login(
      origin: "https://example.invalid", token: "never-upload-me", expiry: nil,
      account: account, slot: UUID(), calendarURL: "https://feed.invalid/private")
    vault.login = login
    var snapshot = SchoolSnapshot(
      origin: login.origin, student: Student(id: account, name: "Private Name"), courses: [],
      updated: Date())
    if withWork { snapshot.localWork = [item.id: item] }
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    try JSONEncoder().encode(snapshot).write(to: store.file(login))
  }
  private func edit(_ target: Int) throws {
    let login = try XCTUnwrap(vault.login)
    var snapshot = try store.restore(login)
    snapshot.scoreTarget = target
    try JSONEncoder().encode(snapshot).write(to: store.file(login))
  }
  override func tearDown() { try? FileManager.default.removeItem(at: folder) }

  @MainActor func testReinstallCanRestoreWithoutEnablingAndPreservesRollback() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let backups = PrivateBackups(cloud: cloud)
    backups.activate(store)
    XCTAssertFalse(backups.enabled)
    XCTAssertTrue(cloud.records.isEmpty)
    await backups.setEnabled(true)
    XCTAssertEqual(cloud.records.count, 1)
    let payload = String(decoding: try XCTUnwrap(cloud.records.values.first), as: UTF8.self)
    for value in ["never-upload-me", "feed.invalid", "Private Name"] {
      XCTAssertFalse(payload.contains(value))
    }
    backups.stop()
    try store.clear()
    try install(withWork: false)
    try edit(93)
    let newDevice = PrivateBackups(cloud: cloud)
    newDevice.activate(store)
    await newDevice.refresh()
    let version = try XCTUnwrap(newDevice.versions.first)
    let login = try XCTUnwrap(vault.login)
    await newDevice.restore(version) { point in
      _ = try self.store.recover(.portable(point), in: self.store.restore(login))
    }
    XCTAssertEqual(try store.restore(login).localWork?[-1], item)
    XCTAssertEqual(try store.points(for: login).first?.target, 93)
    XCTAssertFalse(newDevice.enabled)
    XCTAssertEqual(cloud.saved.count, 1)
  }

  @MainActor func testForegroundResumesPendingWithoutManualBackup() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let first = PrivateBackups(cloud: cloud)
    first.activate(store)
    await first.setEnabled(true)
    try edit(79)
    first.changed()
    first.stop()
    // Reopen before the debounce timer fires. The app must schedule the saved work itself.
    let reopened = PrivateBackups(cloud: cloud)
    let uploaded = expectation(description: "Automatic upload")
    cloud.onSave = { uploaded.fulfill() }
    reopened.activate(store)
    await fulfillment(of: [uploaded], timeout: 5)
    cloud.onSave = nil
    XCTAssertEqual(cloud.records.count, 2)
    let id = try XCTUnwrap(cloud.saved.last)
    let record = try JSONDecoder().decode(BackupEnvelope.self, from: XCTUnwrap(cloud.records[id]))
    XCTAssertEqual(record.point.target, 79)
    reopened.stop()
  }

  @MainActor func testOfflineRestartAndAmbiguousUploadRetry() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let first = PrivateBackups(cloud: cloud)
    first.activate(store)
    await first.setEnabled(true)
    cloud.offline = true
    try edit(88)
    first.changed()
    await first.flush()
    first.stop()
    let second = PrivateBackups(cloud: cloud)
    second.activate(store)
    XCTAssertTrue(second.enabled)
    cloud.offline = false
    cloud.failAfterSave = true
    await second.flush()
    XCTAssertEqual(cloud.records.count, 2)
    cloud.failAfterSave = false
    await second.flush()
    XCTAssertEqual(cloud.saved.count, 3)
    XCTAssertEqual(cloud.saved[1], cloud.saved[2])
    XCTAssertEqual(cloud.records.count, 2)
    await second.flush()
    XCTAssertEqual(cloud.saved.count, 3)
  }

  @MainActor func testChangedAccountsCannotUploadOrRestore() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let backups = PrivateBackups(cloud: cloud)
    backups.activate(store)
    await backups.setEnabled(true)
    let version = try XCTUnwrap(backups.versions.first)
    cloud.onRead = { cloud.user = "different" }
    await backups.restore(version) { _ in XCTFail("iCloud account changed during download") }
    cloud.onRead = nil
    XCTAssertTrue(backups.versions.isEmpty)
    try edit(72)
    backups.changed()
    await backups.flush()
    XCTAssertEqual(cloud.saved.count, 1)
    cloud.user = "owner"
    await backups.refresh()
    cloud.onRead = { try? self.install(6) }
    await backups.restore(version) { _ in XCTFail("Canvas account changed during download") }
    backups.activate(store)
    XCTAssertFalse(backups.enabled)
    await backups.refresh()
    XCTAssertTrue(backups.versions.isEmpty)
    XCTAssertEqual(cloud.records.count, 1)
  }

  @MainActor func testEditDuringUploadAndPause() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let backups = PrivateBackups(cloud: cloud)
    backups.activate(store)
    cloud.onSave = {
      try? self.edit(87)
      backups.changed()
    }
    await backups.setEnabled(true)
    cloud.onSave = nil
    await backups.flush()
    XCTAssertEqual(cloud.saved.count, 2)
    await backups.setEnabled(false)
    try edit(98)
    backups.changed()
    await backups.flush()
    XCTAssertEqual(cloud.saved.count, 2)
    await backups.refresh()
    XCTAssertEqual(backups.versions.count, 2)
  }

  @MainActor func testFullRecoveryListBlocksRestoreWithoutOverwriting() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let backups = PrivateBackups(cloud: cloud)
    backups.activate(store)
    await backups.setEnabled(true)
    let version = try XCTUnwrap(backups.versions.first)
    try edit(95)
    let login = try XCTUnwrap(vault.login)
    let snapshot = try store.restore(login)
    for _ in 0..<5 { _ = try store.recover(.create, in: snapshot) }
    await backups.restore(version) { point in
      _ = try self.store.recover(.portable(point), in: snapshot)
    }
    XCTAssertEqual(try store.restore(login).scoreTarget, 95)
    XCTAssertEqual(try store.points(for: login).count, 5)
    XCTAssertTrue(backups.status.contains("recovery slot"))
  }

  @MainActor func testUnknownSchemaCannotBeApplied() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let backups = PrivateBackups(cloud: cloud)
    backups.activate(store)
    await backups.setEnabled(true)
    let version = try XCTUnwrap(backups.versions.first)
    let data = try XCTUnwrap(cloud.records[version.id])
    var json = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])
    json["schema"] = 999
    cloud.records[version.id] = try JSONSerialization.data(withJSONObject: json)
    await backups.restore(version) { _ in XCTFail("Unexpected schema should be rejected") }
    XCTAssertTrue(backups.status.contains("verify"))
  }

  @MainActor func testPruneOnlyAfterCompleteListFollowingUpload() async throws {
    try install()
    let cloud = MemoryBackupCloud()
    let data = try store.restore(XCTUnwrap(vault.login))
    for i in 1...31 {
      var point = RestorePoint(data)
      point.created = Date(timeIntervalSince1970: TimeInterval(i))
      try cloud.upload(BackupEnvelope(point), owner: "owner")
    }
    let backups = PrivateBackups(cloud: cloud)
    backups.activate(store)
    await backups.refresh()
    XCTAssertTrue(cloud.deletions.isEmpty)
    cloud.failList = true
    await backups.setEnabled(true)
    XCTAssertTrue(cloud.deletions.isEmpty)
    cloud.failList = false
    await backups.backupNow()
    XCTAssertEqual(cloud.deletions.count, 3)
    XCTAssertEqual(cloud.records.count, 30)
    XCTAssertEqual(backups.versions.count, 30)
    XCTAssertNotNil(cloud.records[try XCTUnwrap(cloud.saved.last)])
  }
}
