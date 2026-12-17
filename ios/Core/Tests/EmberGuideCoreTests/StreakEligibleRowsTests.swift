import XCTest
@testable import EmberGuideCore
final class StreakEligibleRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StreakEligibleRows.indices(rows:[(3,false,false,"graded"),(4,true,true,nil),(2,false,true,nil),(nil,false,true,nil)]),[0,2])
        XCTAssertEqual(StreakEligibleRows.indices(rows:[(2,false,false,"submitted"),(2,false,true,nil)]),[1,0])
    }
    func testEdgeCase() {
    let rows: [(Int?, Bool, Bool, String?)] = [(1, false, true, nil), (3, false, false, "submitted"), (2, true, false, nil)]
    XCTAssertEqual(StreakEligibleRows.indices(rows: rows), [1, 0])
}
}
