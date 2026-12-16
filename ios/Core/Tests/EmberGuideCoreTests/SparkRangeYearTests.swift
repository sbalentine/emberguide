import XCTest
@testable import EmberGuideCore
final class SparkRangeYearTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkRangeYear.start(explicit:nil,end:2027,month:12,endMonth:1),2026)
        XCTAssertEqual(SparkRangeYear.start(explicit:2025,end:2027,month:1,endMonth:2),2025)
        XCTAssertNil(SparkRangeYear.start(explicit:nil,end:nil,month:2,endMonth:nil))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkRangeYear.start(explicit: 2020, end: 2025, month: 12, endMonth: 1), 2020)
}
}
