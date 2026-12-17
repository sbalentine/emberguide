import XCTest
@testable import EmberGuideCore
final class ParityChartPointSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ChartPointSelection.indices(percentages:[nil, 0.0, 0.0, 100.0, nil, 101.0]), [1, 2, 3, 5]) }
    func testBoundary1() { XCTAssertEqual(ChartPointSelection.indices(percentages:[-5.0, nil, 150.0]), [0, 2]) }
}
