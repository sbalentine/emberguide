import XCTest
@testable import EmberGuideCore
final class SuggestionExamplesByGroupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionExamplesByGroup.examples(rows:[("a","Quiz"),("x","Lab")],ids:["a","b"]),["a":["Quiz"],"b":[]])
        XCTAssertEqual(SuggestionExamplesByGroup.examples(rows:[],ids:[]),[:])
    }
    func testEdgeCase() {
        let rows: [(String, String)] = [
            ("a", "One"), ("a", "Two"), ("a", "Three"),
            ("a", "Four"), ("a", "Five"), ("a", "Six")
        ]
        let result = SuggestionExamplesByGroup.examples(rows: rows, ids: ["a", "z"])
        XCTAssertEqual(result["a"], ["One", "Two", "Three", "Four", "Five"])
        XCTAssertEqual(result["z"], [])
        XCTAssertEqual(result.count, 2)
    }
}
