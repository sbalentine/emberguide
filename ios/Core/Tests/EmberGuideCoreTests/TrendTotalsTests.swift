import XCTest
@testable import EmberGuideCore
final class TrendTotalsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(TrendTotals.running([(1,0),(8,10),(nil,8),(100,-1),(7,10)]),[90,80])
        XCTAssertEqual(TrendTotals.running([(1,3),(2,3)]),[33.3,50])
    }
    func testEdgeCase() {
    let result = TrendTotals.running([(2, 3), (nil, 4), (5, -2)])
    XCTAssertEqual(result, [66.7])
}
}
