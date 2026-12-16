import XCTest
@testable import EmberGuideCore
final class ParityInstructionLinkTargetsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionLinkTargets.indices(links:["a"], saved:[]), [nil]) }
    func testBoundary1() { XCTAssertEqual(InstructionLinkTargets.indices(links:["b","a"], saved:["a","b"]), [1,0]) }
}
