import XCTest
@testable import EmberGuideCore
final class ParityCategoryMovePreviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryMovePreview.move(groups:[100:"a",200:"b"],selection:[],to:"c"), [100:"a",200:"b"]) }
    func testBoundary1() { XCTAssertEqual(CategoryMovePreview.move(groups:[300:"x"],selection:[300,400],to:nil), [:]) }
}
