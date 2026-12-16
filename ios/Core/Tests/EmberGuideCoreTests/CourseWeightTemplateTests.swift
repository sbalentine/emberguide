import XCTest
@testable import EmberGuideCore
final class CourseWeightTemplateTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseWeightTemplate.copy(rows:[("a","Tests",40)],ids:["x"]),["x":"Tests"])
        XCTAssertNil(CourseWeightTemplate.copy(rows:[("a","Quiz",20)],ids:[]))
    }
    func testEdgeCase() {
    let rows = [("a", "A", 50.0), ("b", "B", 50.0)]
    XCTAssertNil(CourseWeightTemplate.copy(rows: rows, ids: ["x", "x"]))
    XCTAssertNil(CourseWeightTemplate.copy(rows: rows, ids: ["a", "b"]))
    XCTAssertEqual(CourseWeightTemplate.copy(rows: [("a", "A", 50.0)], ids: ["x"]), ["x": "A"])
}
}
