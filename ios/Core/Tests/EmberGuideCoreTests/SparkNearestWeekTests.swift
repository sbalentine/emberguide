import XCTest
@testable import EmberGuideCore
final class SparkNearestWeekTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkNearestWeek.day(candidates:[10,20],today:15),10)
        XCTAssertNil(SparkNearestWeek.day(candidates:[],today:1))
        XCTAssertEqual(SparkNearestWeek.day(candidates:[10,30],today:29),30)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkNearestWeek.day(candidates: [3], today: 10), 3)
    XCTAssertEqual(SparkNearestWeek.day(candidates: [-5, 5], today: 0), -5)
}
}
