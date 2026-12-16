import XCTest
@testable import EmberGuideCore
final class InstructionEmptyStateTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionEmptyState.message(blocks:[]),"No written instructions saved. Open it in Canvas for files or embedded content.")
        XCTAssertNil(InstructionEmptyState.message(blocks:["A"]))
    }
    func testEdgeCase() {
    XCTAssertEqual(
        InstructionEmptyState.message(blocks: ["", "", ""]),
        "No written instructions saved. Open it in Canvas for files or embedded content."
    )
}
}
