import XCTest
@testable import EmberGuideCore
final class ChartCumulativeTotalsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ChartCumulativeTotals.values(rows:[(1,0),(8,10),(3,5)]),[[9,10],[12,15]])
        XCTAssertEqual(ChartCumulativeTotals.values(rows:[(3,0)]),[])
    }
    func testEdgeCase() {
    let totals = ChartCumulativeTotals.values(rows: [(2, 0), (3, 3)])
    XCTAssertEqual(totals, [[5, 3]])
}
}
