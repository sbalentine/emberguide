import CloudKit
import XCTest

@testable import CanvasKit

final class WorkspaceTests: XCTestCase {
  func testFirstInvitationCreatesPrivateZoneShare() async throws {
    let zone = CKRecordZone(zoneName: "Family-test").zoneID
    let share = try await FamilyShare.open(
      zoneID: zone, existing: nil,
      fetch: { _ in XCTFail("No share to fetch"); throw CKError(.unknownItem) },
      save: { $0 })
    XCTAssertEqual(share.recordID.recordName, CKRecordNameZoneWideShare)
    XCTAssertEqual(share.publicPermission, .none)
    XCTAssertEqual(share[CKShare.SystemFieldKey.title] as? String, "EmberGuide Family")
  }

  func testReopenFamilyShare() async throws {
    let zone = CKRecordZone(zoneName: "Family-test").zoneID
    let existing = CKShare(recordZoneID: zone)
    let share = try await FamilyShare.open(
      zoneID: zone, existing: existing.recordID,
      fetch: { id in XCTAssertEqual(id, existing.recordID); return existing },
      save: { _ in XCTFail("Already shared"); throw CKError(.invalidArguments) })
    XCTAssertTrue(share === existing)
  }

  func testConcurrentFamilyShareCreation() async throws {
    let zone = CKRecordZone(zoneName: "Family-test").zoneID
    let existing = CKShare(recordZoneID: zone)
    let share = try await FamilyShare.open(
      zoneID: zone, existing: nil,
      fetch: { id in XCTAssertEqual(id, existing.recordID); return existing },
      save: { share in
        throw CKError(.partialFailure, userInfo: [
          CKPartialErrorsByItemIDKey: [share.recordID: CKError(.serverRecordChanged)]
        ])
      })
    XCTAssertTrue(share === existing)
  }

  func school() -> SchoolSnapshot {
    SchoolSnapshot(
      origin: "https://private.invalid", student: Student(id: 7, name: "Private Student"),
      courses: [], updated: Date())
  }
  func testFeedbackAcrossDevicesKeepsDecisionsPrivate() throws {
    var phone = school()
    let message = FeedbackMessage(commentID: 8, courseID: 3, assignmentID: 6, body: "private text", date: "")
    phone.messages = [message]
    phone.feedbackLedger = FeedbackLedger(owner: "private account")
    phone.applyFeedbackMarks()
    var mac = school()
    var copy = message
    copy.id = UUID()
    copy.unread = false
    mac.messages = [copy]
    mac.feedbackLedger = phone.feedbackLedger
    mac.applyFeedbackMarks()
    XCTAssertEqual(mac.messages?.first?.unread, true)
    mac.feedbackLedger?.set(copy, unread: false)
    var remote = try XCTUnwrap(mac.feedbackLedger)
    var local = try XCTUnwrap(phone.feedbackLedger)
    local.merge(remote.marks)
    phone.feedbackLedger = local
    phone.applyFeedbackMarks()
    XCTAssertEqual(phone.messages?.first?.unread, false)
    local.set(message, unread: true, now: Date(timeIntervalSince1970: 1))
    remote.merge(local.marks)
    XCTAssertEqual(remote.marks, local.marks)
    let bytes = try JSONEncoder().encode(remote.marks)
    let payload = String(decoding: bytes, as: UTF8.self)
    for secret in ["private text", "private account", "private.invalid", "Private Student"] {
      XCTAssertFalse(payload.contains(secret))
    }
    XCTAssertEqual(try RestorePoint(phone).rows(), try RestorePoint(school()).rows())
    XCTAssertFalse(String(decoding: try JSONEncoder().encode(RestorePoint(phone)), as: UTF8.self).contains(message.statusKey))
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

extension WorkspaceTests {
  func testFamilyCategoriesMergePerAssignment() throws {
    var data = school()
    let info = ClassInfo(id:11,name:"Science",hide_final_grades:nil,enrollments:nil)
    var weights = CourseWeights(categories:[.init(id:"a",name:"Labs",percent:"60"),
      .init(id:"b",name:"Tests",percent:"40")],assignments:["1":"b"])
    func rows(_ value:CourseWeights) throws -> WorkspaceRows {
      data.courses = [CanvasCourse(weights:value,info:info,items:[])]
      return try RestorePoint(data).rows()
    }
    var phone = WorkspaceJournal()
    try phone.capture(rows(weights))
    var mac = phone
    var changed = weights
    changed.assignments["1"] = nil
    changed.assignments["2"] = "a"
    try phone.capture(rows(changed))
    weights.assignments["3"] = "b"
    weights.categories[0].name = "Experiments"
    try mac.capture(rows(weights))
    phone.edits.merge(mac.edits) { existing,_ in existing }
    let copy = try JSONDecoder().decode(WorkspaceJournal.self,from:JSONEncoder().encode(phone))
    let applied = try RestorePoint(data).replacingRows(copy.merged()).applying(to:data)
    XCTAssertEqual(applied.courses.first?.weights?.categories,weights.categories)
    XCTAssertEqual(applied.courses.first?.weights?.assignments,["2":"a","3":"b"])
    XCTAssertNil(applied.automaticCategories)
  }
}

extension WorkspaceTests {
  func testSharedAutomationAndManualAssignmentWinAcrossAccounts() throws {
    var data = school()
    let info = ClassInfo(id:11,name:"Science",hide_final_grades:nil,enrollments:nil)
    let weights = CourseWeights(categories:[.init(id:"a",name:"Labs",percent:"60"),
      .init(id:"b",name:"Tests",percent:"40")])
    data.courses = [CanvasCourse(weights:weights,info:info,items:[])]
    var manual = WorkspaceJournal()
    try manual.capture(RestorePoint(data).rows())
    data.automaticCategories = GradeCategorization(pending:[11:[32]])
    try manual.capture(RestorePoint(data).rows())
    let shared = try RestorePoint(data).replacingRows(manual.merged()).applying(to:school())
    XCTAssertEqual(shared.automaticCategories,GradeCategorization())
    var spark = manual
    data.courses[0].weights?.assignments["32"] = "a"
    try manual.capture(RestorePoint(data).rows())
    data.scoreTarget = 88
    try spark.capture(RestorePoint(data).rows())
    data.courses[0].weights?.assignments["32"] = "b"
    try spark.capture(RestorePoint(data).rows(),generated:[11:["32":"b"]])
    manual.edits.merge(spark.edits) { prior,_ in prior }
    spark.edits.merge(manual.edits) { prior,_ in prior }
    XCTAssertEqual(try spark.merged(),try manual.merged())
    let result = try RestorePoint(data).replacingRows(spark.merged()).applying(to:data)
    XCTAssertEqual(result.courses[0].weights?.assignments["32"],"a")
    XCTAssertNil(result.automaticCategories?.pending[11]?.first)
    var disabled = result
    disabled.automaticCategories = nil
    try spark.capture(RestorePoint(result).rows())
    try spark.capture(RestorePoint(disabled).rows())
    XCTAssertNil(try RestorePoint(result).replacingRows(spark.merged()).applying(to:result).automaticCategories)
  }
}
