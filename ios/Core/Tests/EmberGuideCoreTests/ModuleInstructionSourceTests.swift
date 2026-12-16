import XCTest
@testable import EmberGuideCore
final class ModuleInstructionSourceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleInstructionSource.resolve(kind:"Quiz",contentID:"1",assignmentID:"2"),"2")
        XCTAssertNil(ModuleInstructionSource.resolve(kind:"Page",contentID:"1",assignmentID:nil))
        XCTAssertEqual(ModuleInstructionSource.resolve(kind:"Assignment",contentID:"1",assignmentID:nil),"1")
    }
    func testEdgeCase() {
        XCTAssertNil(ModuleInstructionSource.resolve(kind: "Assignment", contentID: nil, assignmentID: "9"))
        XCTAssertNil(ModuleInstructionSource.resolve(kind: "Quiz", contentID: "1", assignmentID: nil))
        XCTAssertEqual(ModuleInstructionSource.resolve(kind: "Assignment", contentID: "", assignmentID: "9"), "")
    }
}
