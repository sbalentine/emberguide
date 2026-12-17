import XCTest
@testable import EmberGuideCore
final class SuggestionCandidateOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionCandidateOrder.ids(graded:["a","b","a","c"],assigned:["b":"x"],hidden:["c"]),["a"])
        XCTAssertEqual(SuggestionCandidateOrder.ids(graded:[],assigned:[:],hidden:[]),[])
    }
    func testEdgeCase() {
    let graded = ["z", "y", "z", "x", "y"]
    let assigned = ["y": "category"]
    let hidden = ["x"]
    XCTAssertEqual(SuggestionCandidateOrder.ids(graded: graded, assigned: assigned, hidden: hidden), ["z"])
    XCTAssertEqual(SuggestionCandidateOrder.ids(graded: ["a", "a", "a"], assigned: [:], hidden: ["a"]), [])
}
}
