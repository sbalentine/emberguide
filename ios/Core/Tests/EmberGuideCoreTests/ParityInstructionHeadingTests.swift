import XCTest
@testable import EmberGuideCore
final class ParityInstructionHeadingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionHeading.title(block:"## "), "") }
    func testBoundary1() { XCTAssertNil(InstructionHeading.title(block:"### Notes")) }
}
