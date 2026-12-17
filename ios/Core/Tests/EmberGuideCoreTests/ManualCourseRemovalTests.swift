import XCTest
@testable import EmberGuideCore
final class ManualCourseRemovalTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualCourseRemoval.message("a",classes:[],assignmentClasses:[]),"Class not found")
        XCTAssertEqual(ManualCourseRemoval.message("a",classes:["a"],assignmentClasses:["a"]),"Remove this class's assignments before removing the class")
        XCTAssertNil(ManualCourseRemoval.message("a",classes:["a"],assignmentClasses:["b"]))
    }
    func testEdgeCase() {
    XCTAssertEqual(
        ManualCourseRemoval.message("b", classes: ["a", "b"], assignmentClasses: ["a", "b"]),
        "Remove this class's assignments before removing the class"
    )
    XCTAssertEqual(
        ManualCourseRemoval.message("c", classes: ["a", "b"], assignmentClasses: ["a"]),
        "Class not found"
    )
    XCTAssertNil(
        ManualCourseRemoval.message("b", classes: ["b"], assignmentClasses: ["a", "c"])
    )
}
}
