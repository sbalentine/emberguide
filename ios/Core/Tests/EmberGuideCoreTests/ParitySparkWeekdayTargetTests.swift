import XCTest
@testable import EmberGuideCore
final class ParitySparkWeekdayTargetTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkWeekdayTarget.day(monday:22, weekday:"friday"), 26) }
    func testBoundary1() { XCTAssertNil(SparkWeekdayTarget.day(monday:15, weekday:"")) }
}
