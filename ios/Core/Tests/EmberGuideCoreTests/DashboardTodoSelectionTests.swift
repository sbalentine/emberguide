import XCTest
@testable import EmberGuideCore
final class DashboardTodoSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DashboardTodoSelection.indices(types:[nil,"planner_note","assignment","planner_note"]),[1,3])
        XCTAssertEqual(DashboardTodoSelection.indices(types:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(
        DashboardTodoSelection.indices(types: ["planner_note", "assignment", "planner_note", nil]),
        [0, 2]
    )
    XCTAssertTrue(DashboardTodoSelection.indices(types: ["assignment", "note", ""]).isEmpty)
}
}
