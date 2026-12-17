import XCTest
@testable import EmberGuideCore
final class ParityCourseDisplayNameTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CourseDisplayName.name("", ["": "Advisory"]), "Advisory") }
    func testBoundary1() { XCTAssertEqual(CourseDisplayName.name("7", ["7": ""]), "") }
}
