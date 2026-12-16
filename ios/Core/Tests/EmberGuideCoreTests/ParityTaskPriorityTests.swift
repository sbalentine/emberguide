import XCTest
@testable import EmberGuideCore
final class ParityTaskPriorityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(TaskPriority.rank(true, daysUntilDue:0), 0) }
    func testBoundary1() { XCTAssertEqual(TaskPriority.rank(false, daysUntilDue:2), 3) }
}
