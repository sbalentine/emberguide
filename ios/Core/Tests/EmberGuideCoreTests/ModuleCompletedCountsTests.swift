import XCTest
@testable import EmberGuideCore
final class ModuleCompletedCountsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleCompletedCounts.totals(rows:[(1,"late"),(1,"done"),(2,nil)]),[1:2,2:0])
        XCTAssertEqual(ModuleCompletedCounts.totals(rows:[]),[:])
    }
    func testEdgeCase() {
    let rows: [(Int, String?)] = [(3, nil), (3, "done"), (4, "missing")]
    XCTAssertEqual(ModuleCompletedCounts.totals(rows: rows), [3: 1, 4: 0])
}
}
