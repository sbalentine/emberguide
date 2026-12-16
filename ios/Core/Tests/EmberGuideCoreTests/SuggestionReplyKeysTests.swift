import XCTest
@testable import EmberGuideCore
final class SuggestionReplyKeysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionReplyKeys.missing(requested:["b","a","b"],received:["a","c"]),["b"])
        XCTAssertEqual(SuggestionReplyKeys.missing(requested:[],received:[]),[])
    }
    func testEdgeCase() {
        let result = SuggestionReplyKeys.missing(requested: ["x", "y", "x", "z"], received: ["y"])
        XCTAssertEqual(result, ["x", "z"])
        XCTAssertTrue(SuggestionReplyKeys.missing(requested: ["a"], received: ["a", "a"]).isEmpty)
    }
}
