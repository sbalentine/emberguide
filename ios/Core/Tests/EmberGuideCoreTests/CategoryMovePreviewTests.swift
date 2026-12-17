import XCTest
@testable import EmberGuideCore
final class CategoryMovePreviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryMovePreview.move(groups:[1:"a",2:"b"],selection:[1,3],to:"c"),[1:"c",2:"b",3:"c"])
        XCTAssertEqual(CategoryMovePreview.move(groups:[1:"a"],selection:[1],to:nil),[:])
    }
    func testEdgeCase() {
        let result = CategoryMovePreview.move(groups: [4: "x", 5: "y"], selection: [5], to: "z")
        XCTAssertEqual(result, [4: "x", 5: "z"])
        XCTAssertTrue(CategoryMovePreview.move(groups: [:], selection: [9], to: nil).isEmpty)
    }
}
