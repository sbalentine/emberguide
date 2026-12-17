import XCTest
@testable import EmberGuideCore
final class ParityCourseAliasRestoreTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CourseAliasRestore.decode(json: "{\"a\":null}"), [:]) }
    func testBoundary1() { XCTAssertEqual(CourseAliasRestore.decode(json: "{\"a\":\"\",\"b\":\"History\"}"), ["a":"","b":"History"]) }
}
