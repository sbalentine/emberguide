import XCTest
@testable import EmberGuideCore
final class ParityInstructionParagraphsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionParagraphs.blocks(text:"\n\nFirst\nSecond"), ["First\nSecond"]) }
    func testBoundary1() { XCTAssertEqual(InstructionParagraphs.blocks(text:"A\n\n"), ["A"]) }
}
