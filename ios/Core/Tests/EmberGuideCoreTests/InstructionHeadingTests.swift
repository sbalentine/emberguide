import XCTest
@testable import EmberGuideCore
final class InstructionHeadingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionHeading.title(block:"##  Homework "),"Homework")
        XCTAssertNil(InstructionHeading.title(block:"# Title"))
        XCTAssertNil(InstructionHeading.title(block:" ## x"))
    }
    func testEdgeCase() {
    XCTAssertEqual(InstructionHeading.title(block: "##   spaced  out  "), "spaced  out")
}
}
