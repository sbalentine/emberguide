import XCTest
@testable import EmberGuideCore
final class ModuleParagraphsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleParagraphs.normalize(text:"  one  two\n\n\n three "),"one two\n\nthree")
        XCTAssertEqual(ModuleParagraphs.normalize(text:"  \t "),"")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleParagraphs.normalize(text: "a\t \t b\n\n \n c"), "a b\n\nc")
    XCTAssertEqual(ModuleParagraphs.normalize(text: ""), "")
}
}
