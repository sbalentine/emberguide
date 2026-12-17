import XCTest
@testable import EmberGuideCore
final class ParityCategoryResponseTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryResponse.valid(choices: ["1": "A", "2": "B"], ids: ["1"], categories: ["A", "B"]), false) }
    func testBoundary1() { XCTAssertEqual(CategoryResponse.valid(choices: [:], ids: [], categories: []), true) }
}
