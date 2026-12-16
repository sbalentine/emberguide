import XCTest
@testable import EmberGuideCore
final class ReviewPriorityOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewPriorityOrder.ids(rows:[(1,nil,"A","x"),(2,10,"B","y"),(3,10,"A","z")]),[3,2,1])
        XCTAssertEqual(ReviewPriorityOrder.ids(rows:[]),[])
    }
    func testEdgeCase() {
    let result = ReviewPriorityOrder.ids(rows: [(7, 5, "Z", "b"), (8, 5, "Z", "a")])
    XCTAssertEqual(result, [8, 7])
}
}
