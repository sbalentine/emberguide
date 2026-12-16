import XCTest
@testable import EmberGuideCore
final class CourseAliasSearchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseAliasSearch.ids(original:["a":"Biology","b":"Math"],aliases:["a":"Science"],query:" scI "),["a"])
        XCTAssertEqual(CourseAliasSearch.ids(original:["z":"Art"],aliases:["a":"Art"],query:"art"),["z"])
    }
    func testEdgeCase() {
    let result = CourseAliasSearch.ids(original: ["b": "Math", "a": "Biology"], aliases: ["b": "Numbers"], query: "   ")
    XCTAssertEqual(result, ["a", "b"])
}
}
