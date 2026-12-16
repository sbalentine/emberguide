import XCTest
@testable import EmberGuideCore
final class CategoryResponseTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryResponse.valid(choices:["1":"A"],ids:["1"],categories:["A"]),true)
        XCTAssertEqual(CategoryResponse.valid(choices:["1":"X"],ids:["1"],categories:["A"]),false)
        XCTAssertEqual(CategoryResponse.valid(choices:[:],ids:["1"],categories:["A"]),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(CategoryResponse.valid(choices: ["1": "A", "2": "B"], ids: ["1", "2"], categories: ["A", "B", "C"]), true)
}
}
