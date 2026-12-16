import XCTest
@testable import EmberGuideCore
final class PlannerDeadlinePriorityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerDeadlinePriority.ids(rows:[(1,nil,"A"),(3,2,"z"),(2,2,"B")]),[2,3,1])
        XCTAssertEqual(PlannerDeadlinePriority.ids(rows:[]),[])
    }
    func testEdgeCase() {
        let rows = [(4, 9, "Alpha"), (2, 9, "alpha"), (6, nil, "z")]
        XCTAssertEqual(PlannerDeadlinePriority.ids(rows: rows), [2, 4, 6])
    }
}
