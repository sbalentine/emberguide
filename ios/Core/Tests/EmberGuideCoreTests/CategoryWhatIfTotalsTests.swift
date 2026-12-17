import XCTest
@testable import EmberGuideCore
final class CategoryWhatIfTotalsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryWhatIfTotals.apply(totals:["a":[1,4]],category:"a",score:3,possible:4),["a":[4,8]])
        XCTAssertEqual(CategoryWhatIfTotals.apply(totals:[:],category:"b",score:0,possible:5),["b":[0,5]])
    }
    func testEdgeCase() {
        let merged = CategoryWhatIfTotals.apply(totals: ["a": [1, 4], "b": [2, 3]], category: "a", score: 3, possible: 4)
        XCTAssertEqual(merged["a"], [4, 8])
        XCTAssertEqual(merged["b"], [2, 3])
        XCTAssertEqual(merged.count, 2)
        let fresh = CategoryWhatIfTotals.apply(totals: [:], category: "b", score: 0, possible: 5)
        XCTAssertEqual(fresh["b"], [0, 5])
    }
}
