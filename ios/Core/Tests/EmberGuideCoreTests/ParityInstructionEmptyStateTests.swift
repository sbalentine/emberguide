import XCTest
@testable import EmberGuideCore
final class ParityInstructionEmptyStateTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionEmptyState.message(blocks:["", ""]), "No written instructions saved. Open it in Canvas for files or embedded content.") }
    func testBoundary1() { XCTAssertNil(InstructionEmptyState.message(blocks:[" "])) }
}
