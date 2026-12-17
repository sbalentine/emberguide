import XCTest
@testable import EmberGuideCore
final class ChartPointSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ChartPointSelection.indices(percentages:[nil,0,101,nil]),[1,2])
        XCTAssertEqual(ChartPointSelection.indices(percentages:[]),[])
    }
    func testEdgeCase() {
    let values: [Double?] = [0.0, 100.0, 250.0, nil]
    XCTAssertEqual(ChartPointSelection.indices(percentages: values), [0, 1, 2])
    XCTAssertTrue(ChartPointSelection.indices(percentages: [nil, nil]).isEmpty)
}
}
