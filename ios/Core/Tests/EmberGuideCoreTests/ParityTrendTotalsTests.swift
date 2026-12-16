import XCTest
@testable import EmberGuideCore
final class ParityTrendTotalsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(TrendTotals.running([(0.0, 0.0), (12.0, 6.0)]), [200.0]) }
    func testBoundary1() { XCTAssertEqual(TrendTotals.running([(1.0, 6.0), (5.0, 3.0)]), [16.7, 66.7]) }
}
