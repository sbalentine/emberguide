import XCTest
@testable import EmberGuideCore
final class ParityManualCourseRemovalTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ManualCourseRemoval.message("z", classes: ["z"], assignmentClasses: [])) }
    func testBoundary1() { XCTAssertEqual(ManualCourseRemoval.message("b", classes: ["a", "b"], assignmentClasses: ["b"]), "Remove this class's assignments before removing the class") }
}
