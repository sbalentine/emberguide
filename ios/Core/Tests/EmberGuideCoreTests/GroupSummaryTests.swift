import XCTest
@testable import EmberGuideCore
final class GroupSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GroupSummary.summary([nil]),"1 item")
        XCTAssertEqual(GroupSummary.summary([true,nil,false]),"3 items · 1 of 2 assignments done")
    }
    func testEdgeCase() {
        XCTAssertEqual(GroupSummary.summary([]), "0 items")
        XCTAssertEqual(GroupSummary.summary([false, false]), "2 items · 0 of 2 assignments done")
        XCTAssertEqual(GroupSummary.summary([true]), "1 item · 1 of 1 assignments done")
    }
}
