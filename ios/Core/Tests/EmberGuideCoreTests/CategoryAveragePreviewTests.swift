import XCTest
@testable import EmberGuideCore
final class CategoryAveragePreviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryAveragePreview.averages(totals:["a":[4,3],"b":[2,4,1,2]]),["a":133.3])
        XCTAssertEqual(CategoryAveragePreview.averages(totals:["a":[0,5]]),["a":0])
    }
    func testEdgeCase() {
    let totals = ["a": [3.0, 0.0], "b": [2.0, 4.0], "c": [5.0]]
    let result = CategoryAveragePreview.averages(totals: totals)
    XCTAssertEqual(result.count, 1)
    XCTAssertEqual(result["b"], 50.0)
    XCTAssertNil(result["a"])
    XCTAssertNil(result["c"])
}
}
