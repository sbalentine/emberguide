import XCTest
@testable import EmberGuideCore
final class WeightedCategoryBreakdownTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedCategoryBreakdown.groups(rows:[("a",2,3),(nil,2,2),("a",0,5)]),["a":[2,8]])
        XCTAssertEqual(WeightedCategoryBreakdown.groups(rows:[]),[:])
    }
    func testEdgeCase() {
    let result = WeightedCategoryBreakdown.groups(rows: [("x", 4, 6), ("y", 1, 2), ("x", 2, 3)])
    XCTAssertEqual(result["x"], [6.0, 9.0])
    XCTAssertEqual(result["y"], [1.0, 2.0])
}
}
