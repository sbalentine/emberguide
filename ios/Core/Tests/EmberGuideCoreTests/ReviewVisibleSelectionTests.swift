import XCTest
@testable import EmberGuideCore
final class ReviewVisibleSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewVisibleSelection.selected(selection:[2,3,4],visible:[3,2,1],done:[2]),[3])
        XCTAssertEqual(ReviewVisibleSelection.selected(selection:[],visible:[1],done:[]),[])
    }
    func testEdgeCase() {
    let result = ReviewVisibleSelection.selected(selection: [5, 9], visible: [9, 5, 9], done: [5])
    XCTAssertEqual(result, [9, 9])
    let empty = ReviewVisibleSelection.selected(selection: [1], visible: [], done: [1])
    XCTAssertEqual(empty, [])
}
}
