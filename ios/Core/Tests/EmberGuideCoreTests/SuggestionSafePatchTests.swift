import XCTest
@testable import EmberGuideCore
final class SuggestionSafePatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionSafePatch.patch(choices:["a":"x","b":"y","c":"x"],eligible:["a","b","c"],manual:["c":"y"],allowed:["x"]),["a":"x"])
        XCTAssertEqual(SuggestionSafePatch.patch(choices:[:],eligible:[],manual:[:],allowed:[]),[:])
    }
    func testEdgeCase() {
    let result = SuggestionSafePatch.patch(
        choices: ["a": "x", "b": "y"],
        eligible: ["a"],
        manual: ["b": "z"],
        allowed: ["x", "y"]
    )
    XCTAssertEqual(result, ["a": "x"])
}
}
