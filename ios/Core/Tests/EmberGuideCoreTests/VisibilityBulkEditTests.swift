import XCTest
@testable import EmberGuideCore
final class VisibilityBulkEditTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(VisibilityBulkEdit.apply(saved:[1,2],selected:[2,4],hidden:true),[1,2,4])
        XCTAssertEqual(VisibilityBulkEdit.apply(saved:[2,4],selected:[2],hidden:false),[4])
    }
    func testEdgeCase() {
        XCTAssertEqual(VisibilityBulkEdit.apply(saved: [5, 5, 1], selected: [1, 5], hidden: true), [1, 5])
        XCTAssertEqual(VisibilityBulkEdit.apply(saved: [3, 8], selected: [], hidden: false), [3, 8])
        XCTAssertEqual(VisibilityBulkEdit.apply(saved: [4, 2, 4], selected: [4], hidden: false), [2])
        XCTAssertEqual(VisibilityBulkEdit.apply(saved: [], selected: [], hidden: true), [])
    }
}
