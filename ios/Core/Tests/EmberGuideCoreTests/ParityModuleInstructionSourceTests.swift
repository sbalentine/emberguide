import XCTest
@testable import EmberGuideCore
final class ParityModuleInstructionSourceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleInstructionSource.resolve(kind: "Quiz", contentID: "", assignmentID: "7"), "7") }
    func testBoundary1() { XCTAssertNil(ModuleInstructionSource.resolve(kind: "Discussion", contentID: "3", assignmentID: "4")) }
}
