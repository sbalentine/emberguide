import XCTest
@testable import EmberGuideCore
final class CategoryBulkMatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryBulkMatch.matches(names:[4:"Quiz 2",1:"Quiz 1"],query:" quiz ",mapped:[1]),[4])
        XCTAssertEqual(CategoryBulkMatch.matches(names:[1:"Test"],query:"",mapped:[]),[])
    }
    func testEdgeCase() {
    let result = CategoryBulkMatch.matches(
        names: [12: "Midterm", 5: "midterm review", 8: "Final"],
        query: "  MIDTERM  ",
        mapped: [5, 8]
    )
    XCTAssertEqual(result, [12])
    XCTAssertTrue(CategoryBulkMatch.matches(names: [1: "Alpha"], query: "   ", mapped: []).isEmpty)
}
}
