import XCTest
@testable import EmberGuideCore
final class ParitySparkRangeYearTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkRangeYear.start(explicit:nil, end:2030, month:3, endMonth:2), 2029) }
    func testBoundary1() { XCTAssertEqual(SparkRangeYear.start(explicit:2024, end:2026, month:3, endMonth:2), 2024) }
}
