import XCTest
@testable import EmberGuideCore
final class ParitySparkWeekTimingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkWeekTiming.label(start: 8, today: 7), "future week") }
    func testBoundary1() { XCTAssertEqual(SparkWeekTiming.label(start: 6, today: 7), "includes today") }
}
