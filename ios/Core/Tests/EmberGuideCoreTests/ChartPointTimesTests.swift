import XCTest
@testable import EmberGuideCore
final class ChartPointTimesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ChartPointTimes.millis(rows:[(12,0),(13,nil),(14,98)]),[12000,14000])
        XCTAssertEqual(ChartPointTimes.millis(rows:[(-1,100)]),[-1000])
    }
    func testEdgeCase() {
    let points = ChartPointTimes.millis(rows: [(0, 0.0), (7, nil)])
    XCTAssertEqual(points, [0])
}
}
