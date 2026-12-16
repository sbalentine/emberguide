import XCTest
@testable import EmberGuideCore
final class SuggestionBadCategoriesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionBadCategories.invalid(choices:["x":"Q","y":"q"],allowed:["q"]),["x"])
        XCTAssertEqual(SuggestionBadCategories.invalid(choices:[:],allowed:[]),[])
    }
    func testEdgeCase() {
        let result = SuggestionBadCategories.invalid(choices: ["b": "z", "a": "z"], allowed: [])
        XCTAssertEqual(result, ["a", "b"])
        XCTAssertEqual(SuggestionBadCategories.invalid(choices: ["a": "q"], allowed: ["q", "r"]), [])
    }
}
