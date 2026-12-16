import XCTest
@testable import EmberGuideCore
final class ParityChartPointTimesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ChartPointTimes.millis(rows:[]), []) }
    func testBoundary1() { XCTAssertEqual(ChartPointTimes.millis(rows:[(30, 25.0), (10, 75.0), (20, nil)]), [30000, 10000]) }
}
