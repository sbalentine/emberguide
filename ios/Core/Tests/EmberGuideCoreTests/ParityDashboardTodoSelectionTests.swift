import XCTest
@testable import EmberGuideCore
final class ParityDashboardTodoSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DashboardTodoSelection.indices(types:["planner_note"]), [0]) }
    func testBoundary1() { XCTAssertEqual(DashboardTodoSelection.indices(types:["Planner_Note","planner_note"]), [1]) }
}
