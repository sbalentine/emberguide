import XCTest
@testable import EmberGuideCore
final class VisibleCourseGroupsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(VisibleCourseGroups.filtered(["a":["1"],"b":[]],hidden:["a"]),["b":[]])
        XCTAssertEqual(VisibleCourseGroups.filtered(["c":["2"]],hidden:[]),["c":["2"]])
    }
    func testEdgeCase() {
    let result = VisibleCourseGroups.filtered(["a": ["1", "2"], "b": ["3"]], hidden: ["a"])
    XCTAssertEqual(result, ["b": ["3"]])
    let emptyResult = VisibleCourseGroups.filtered(["a": [], "b": ["1"]], hidden: ["a", "b"])
    XCTAssertTrue(emptyResult.isEmpty)
}
}
