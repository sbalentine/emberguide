import XCTest
@testable import EmberGuideCore
final class ParityChartAssignmentPercentsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ChartAssignmentPercents.values(rows:[(0,5)]), [0.0]) }
    func testBoundary1() { XCTAssertEqual(ChartAssignmentPercents.values(rows:[(2,7),(-3,7)]), [28.6,-42.9]) }
}
