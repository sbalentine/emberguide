import XCTest
@testable import EmberGuideCore
final class RecipientListFailureTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(RecipientListFailure.error(rows:[],label:"backup",required:true),"Enter at least one backup email address")
        XCTAssertEqual(RecipientListFailure.error(rows:[("x",false)],label:"digest",required:false),"Invalid email address: x")
        XCTAssertNil(RecipientListFailure.error(rows:[],label:"digest",required:false))
    }
    func testEdgeCase() {
    XCTAssertEqual(RecipientListFailure.error(rows: [("good", true), ("bad", false), ("worse", false)], label: "team", required: true), "Invalid email address: bad")
}
}
