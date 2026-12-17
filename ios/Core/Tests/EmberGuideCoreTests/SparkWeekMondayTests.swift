import XCTest
@testable import EmberGuideCore
final class SparkWeekMondayTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkWeekMonday.offset(sundayBased:0),6)
        XCTAssertEqual(SparkWeekMonday.offset(sundayBased:1),0)
        XCTAssertEqual(SparkWeekMonday.offset(sundayBased:6),5)
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkWeekMonday.offset(sundayBased: 7), 6)
        XCTAssertEqual(SparkWeekMonday.offset(sundayBased: 13), 5)
        XCTAssertEqual(SparkWeekMonday.offset(sundayBased: -6), 0)
    }
}
