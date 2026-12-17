import XCTest
@testable import EmberGuideCore
final class PlannerCommentOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerCommentOrder.ids(rows:[(1," ",5),(2,"Hi",nil),(3,"Note",9)]),[3,2])
        XCTAssertEqual(PlannerCommentOrder.ids(rows:[]),[])
    }
    func testEdgeCase() {
    let result = PlannerCommentOrder.ids(rows: [(7, "A", 3), (5, "B", 3)])
    XCTAssertEqual(result, [5, 7])
}
}
