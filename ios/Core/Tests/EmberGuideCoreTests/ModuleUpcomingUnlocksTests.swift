import XCTest
@testable import EmberGuideCore
final class ModuleUpcomingUnlocksTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleUpcomingUnlocks.ordered(rows:[(1,true,9),(2,true,8),(3,false,7),(4,true,5)],now:5),[2,1])
        XCTAssertEqual(ModuleUpcomingUnlocks.ordered(rows:[],now:0),[])
    }
    func testEdgeCase() {
        let rows: [(Int, Bool, Int?)] = [(5, true, 6), (3, true, 6), (4, false, 6), (6, true, 4)]
        XCTAssertEqual(ModuleUpcomingUnlocks.ordered(rows: rows, now: 4), [3, 5])
        XCTAssertTrue(ModuleUpcomingUnlocks.ordered(rows: [(1, false, 9)], now: 0).isEmpty)
    }
}
