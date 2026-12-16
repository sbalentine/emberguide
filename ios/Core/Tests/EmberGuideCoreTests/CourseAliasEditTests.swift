import XCTest
@testable import EmberGuideCore
final class CourseAliasEditTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseAliasEdit.edit(saved:["1":"Math","2":"Art"],id:"1",name:" ",original:"Algebra"),["2":"Art"])
        XCTAssertEqual(CourseAliasEdit.edit(saved:[:],id:"4",name:" Bio ",original:"Science"),["4":"Bio"])
    }
    func testEdgeCase() {
    let base = ["a": "Alpha", "b": "Beta"]
    let removed = CourseAliasEdit.edit(saved: base, id: "a", name: "   ", original: "Alpha")
    XCTAssertEqual(removed, ["b": "Beta"])
    let unchanged = CourseAliasEdit.edit(saved: removed, id: "a", name: "Alpha", original: "Alpha")
    XCTAssertEqual(unchanged, ["b": "Beta"])
    let restored = CourseAliasEdit.edit(saved: unchanged, id: "a", name: " Gamma ", original: "Alpha")
    XCTAssertEqual(restored, ["a": "Gamma", "b": "Beta"])
    XCTAssertEqual(restored.count, 2)
    let empty = CourseAliasEdit.edit(saved: [:], id: "a", name: "\n", original: "Alpha")
    XCTAssertTrue(empty.isEmpty)
}
}
