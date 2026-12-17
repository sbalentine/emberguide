import XCTest
@testable import EmberGuideCore
final class ParityGradingTotalsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingTotals.sum(rows:[(1.5, nil), (2.5, 3.5)]), [4.0, 3.5]) }
    func testBoundary1() { XCTAssertEqual(GradingTotals.sum(rows:[(nil, 6.0), (3.0, 3.0), (nil, nil)]), [3.0, 9.0]) }
}
