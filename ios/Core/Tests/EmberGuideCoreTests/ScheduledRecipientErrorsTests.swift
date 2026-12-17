import XCTest
@testable import EmberGuideCore
final class ScheduledRecipientErrorsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduledRecipientErrors.failure(backup:[],digest:[],backupOn:true,digestOn:true),"Enter at least one backup recipient email address")
        XCTAssertEqual(ScheduledRecipientErrors.failure(backup:[],digest:[("bad",false)],backupOn:false,digestOn:false),"Invalid email address: bad")
        XCTAssertNil(ScheduledRecipientErrors.failure(backup:[],digest:[],backupOn:false,digestOn:false))
    }
    func testEdgeCase() {
    XCTAssertEqual(ScheduledRecipientErrors.failure(backup: [("a@b.com", true)], digest: [], backupOn: true, digestOn: true), "Enter at least one digest recipient email address")
}
}
