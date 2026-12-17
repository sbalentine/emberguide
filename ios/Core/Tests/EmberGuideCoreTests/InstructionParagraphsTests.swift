import XCTest
@testable import EmberGuideCore
final class InstructionParagraphsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionParagraphs.blocks(text:"A\nB\n\n\n## Work\n\nC"),["A\nB","## Work","C"])
        XCTAssertEqual(InstructionParagraphs.blocks(text:"\n\n"),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(InstructionParagraphs.blocks(text: "One\nTwo\n\n\n\nThree"), ["One\nTwo", "Three"])
    XCTAssertEqual(InstructionParagraphs.blocks(text: ""), [])
}
}
