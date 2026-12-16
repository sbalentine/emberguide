import XCTest
@testable import EmberGuideCore
final class ParityCourseIconTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CourseIcon.symbol("Science Art"), "🧪") }
    func testBoundary1() { XCTAssertEqual(CourseIcon.symbol(""), "🎓") }
}
