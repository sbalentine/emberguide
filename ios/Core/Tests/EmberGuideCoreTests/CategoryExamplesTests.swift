import XCTest
@testable import EmberGuideCore
final class CategoryExamplesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryExamples.examples(rows:[("a","1"),("b","2"),("a","3")],id:"a"),["1","3"])
        XCTAssertEqual(CategoryExamples.examples(rows:[],id:"x"),[])
    }
    func testEdgeCase() {
    let rows = [("a", "1"), ("a", "2"), ("a", "3"), ("a", "4"), ("a", "5"), ("a", "6")]
    let result = CategoryExamples.examples(rows: rows, id: "a")
    XCTAssertEqual(result, ["1", "2", "3", "4", "5"])
    XCTAssertEqual(result.count, 5)
}
}
