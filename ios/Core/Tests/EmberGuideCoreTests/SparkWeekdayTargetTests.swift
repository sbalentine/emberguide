import XCTest
@testable import EmberGuideCore
final class SparkWeekdayTargetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkWeekdayTarget.day(monday:8,weekday:"Sunday"),14)
        XCTAssertEqual(SparkWeekdayTarget.day(monday:8,weekday:"MONDAY"),8)
        XCTAssertNil(SparkWeekdayTarget.day(monday:8,weekday:"?"))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkWeekdayTarget.day(monday: 1, weekday: "Saturday"), 6)
    XCTAssertNil(SparkWeekdayTarget.day(monday: 1, weekday: "sundae"))
}
}
