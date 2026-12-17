import XCTest
@testable import EmberGuideCore
final class ParityCourseAliasCollisionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CourseAliasCollisions.duplicates(original:["1":"Same","2":"same"],aliases:["2":"Different"]), []) }
    func testBoundary1() { XCTAssertEqual(CourseAliasCollisions.duplicates(original:["100":"Alpha","20":"alpha","3":"ALPHA"],aliases:[:]), ["100","20","3"]) }
}
