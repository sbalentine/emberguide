import XCTest
@testable import EmberGuideCore
final class ParityManualActionCheckTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ManualActionCheck.error(action: "delete_course", id: "c1", courses: ["c1"], assignments: [])) }
    func testBoundary1() { XCTAssertEqual(ManualActionCheck.error(action: "update_assignment", id: "missing", courses: [], assignments: ["a1"]), "Assignment not found") }
}
