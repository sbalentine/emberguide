import XCTest
@testable import EmberGuideCore
final class CourseAliasCollisionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseAliasCollisions.duplicates(original:["1":"A","2":"B"],aliases:["2":"a"]),["1","2"])
        XCTAssertEqual(CourseAliasCollisions.duplicates(original:[:],aliases:[:]),[])
    }
    func testEdgeCase() {
    let original = ["10": "Alpha", "20": "beta", "30": "ALPHA"]
    let aliases = ["30": "alpha", "40": "beta"]
    XCTAssertEqual(CourseAliasCollisions.duplicates(original: original, aliases: aliases), ["10", "20", "30", "40"])
    XCTAssertEqual(CourseAliasCollisions.duplicates(original: ["7": "Solo"], aliases: ["7": "Solo"]), [])
}
}
