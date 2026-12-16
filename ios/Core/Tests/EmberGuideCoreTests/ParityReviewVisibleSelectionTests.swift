import XCTest
@testable import EmberGuideCore
final class ParityReviewVisibleSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewVisibleSelection.selected(selection:[4,5,6], visible:[6,4,6], done:[]), [6,4,6]) }
    func testBoundary1() { XCTAssertEqual(ReviewVisibleSelection.selected(selection:[10,20], visible:[20,10,30], done:[30]), [20,10]) }
}
