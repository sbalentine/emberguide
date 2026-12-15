import XCTest
@testable import EmberGuideCore
final class TaskPriorityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(TaskPriority.rank(true,daysUntilDue:3),0)
        XCTAssertEqual(TaskPriority.rank(false,daysUntilDue:0),1)
        XCTAssertEqual(TaskPriority.rank(false,daysUntilDue:1),2)
        XCTAssertEqual(TaskPriority.rank(false,daysUntilDue:5),3)
    }
    func testEdgeCase() {
    XCTAssertEqual(TaskPriority.rank(false, daysUntilDue: -4), 3)
    XCTAssertEqual(TaskPriority.rank(true, daysUntilDue: -4), 0)
    XCTAssertEqual(TaskPriority.rank(true, daysUntilDue: 1), 0)
}
}
