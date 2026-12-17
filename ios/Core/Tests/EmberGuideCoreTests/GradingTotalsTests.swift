import XCTest
@testable import EmberGuideCore
final class GradingTotalsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradingTotals.sum(rows:[(1,0),(nil,2),(4,5)]),[5,7])
        XCTAssertEqual(GradingTotals.sum(rows:[]),[0,0])
    }
    func testEdgeCase() {
    let totals = GradingTotals.sum(rows: [(-2.5, 5.0), (nil, 0.0)])
    XCTAssertEqual(totals[0], -2.5, accuracy: 1e-9)
    XCTAssertEqual(totals[1], 5.0, accuracy: 1e-9)
    XCTAssertEqual(GradingTotals.sum(rows: [(3.0, 4.0)]), [3.0, 4.0])
}
}
