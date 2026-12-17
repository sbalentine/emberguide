import XCTest
@testable import EmberGuideCore
final class SparkWeekTimingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkWeekTiming.label(start:1,today:7),"includes today")
        XCTAssertEqual(SparkWeekTiming.label(start:1,today:8),"past week")
        XCTAssertEqual(SparkWeekTiming.label(start:2,today:1),"future week")
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkWeekTiming.label(start: 7, today: 13), "includes today")
    XCTAssertEqual(SparkWeekTiming.label(start: 1, today: 8), "past week")
    XCTAssertEqual(SparkWeekTiming.label(start: 15, today: 14), "future week")
    XCTAssertEqual(SparkWeekTiming.label(start: 24, today: 30), "includes today")
    XCTAssertEqual(SparkWeekTiming.label(start: 30, today: 29), "future week")
}
}
