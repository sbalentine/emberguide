import XCTest
@testable import EmberGuideCore
final class GradeAssignmentKeyTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeAssignmentKey.key("33",custom:false),"canvas-33")
        XCTAssertEqual(GradeAssignmentKey.key("custom-12",custom:true),"custom-12")
    }
    func testEdgeCase() {
    XCTAssertEqual(GradeAssignmentKey.key("33", custom: false), "canvas-33")
    XCTAssertEqual(GradeAssignmentKey.key("custom-12", custom: true), "custom-12")
    XCTAssertEqual(GradeAssignmentKey.key("", custom: false), "canvas-")
    XCTAssertEqual(GradeAssignmentKey.key("", custom: true), "")
}
}
