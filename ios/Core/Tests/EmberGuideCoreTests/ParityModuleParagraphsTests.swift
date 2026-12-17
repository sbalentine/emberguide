import XCTest
@testable import EmberGuideCore
final class ParityModuleParagraphsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleParagraphs.normalize(text:"a \t\t b\n\n\n\n c"), "a b\n\nc") }
    func testBoundary1() { XCTAssertEqual(ModuleParagraphs.normalize(text:"alpha\n  beta  \n\ngamma"), "alpha\nbeta\n\ngamma") }
}
