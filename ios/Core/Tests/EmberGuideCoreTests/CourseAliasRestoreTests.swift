import XCTest
@testable import EmberGuideCore
final class CourseAliasRestoreTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseAliasRestore.decode(json:"{\"a\":\"Art\"}"),["a":"Art"])
        XCTAssertEqual(CourseAliasRestore.decode(json:"["),[:])
    }
    func testEdgeCase() {
    XCTAssertEqual(CourseAliasRestore.decode(json: "{}"), [:])
    XCTAssertEqual(CourseAliasRestore.decode(json: ""), [:])
    XCTAssertEqual(CourseAliasRestore.decode(json: "{\"a\":42}"), [:])
    XCTAssertEqual(CourseAliasRestore.decode(json: "{\"b\":\"Biology\",\"c\":\"Chemistry\"}"), ["b": "Biology", "c": "Chemistry"])
}
}
