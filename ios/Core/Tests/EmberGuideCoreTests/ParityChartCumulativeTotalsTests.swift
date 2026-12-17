import XCTest
@testable import EmberGuideCore
final class ParityChartCumulativeTotalsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ChartCumulativeTotals.values(rows:[(5,0),(2,8)]), [[7,8]]) }
    func testBoundary1() { XCTAssertEqual(ChartCumulativeTotals.values(rows:[(0,3),(4,7)]), [[0,3],[4,10]]) }
}
