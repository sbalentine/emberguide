import XCTest
@testable import EmberGuideCore
final class ParityCategoryExamplesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryExamples.examples(rows:[("a","1"),("b","2")],id:"c"), []) }
    func testBoundary1() { XCTAssertEqual(CategoryExamples.examples(rows:[("a","1"),("b","x"),("a","2"),("a","3"),("b","y"),("a","4"),("a","5"),("a","6")],id:"a"), ["1","2","3","4","5"]) }
}
