import XCTest
@testable import EmberGuideCore
final class ChartAssignmentPercentsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ChartAssignmentPercents.values(rows:[(2,3),(0,0),(11,10)]),[66.7,nil,110])
        XCTAssertEqual(ChartAssignmentPercents.values(rows:[]),[])
    }
    func testEdgeCase() {
    let result = ChartAssignmentPercents.values(rows: [(1, 3), (-5, 20), (5, -2)])
    XCTAssertEqual(result[0] ?? 0, 33.3)
    XCTAssertEqual(result[1] ?? 0, -25.0)
    XCTAssertNil(result[2])
}
}
