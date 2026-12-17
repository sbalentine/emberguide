import XCTest
@testable import EmberGuideCore
final class WeightedTrendFilterTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedTrendFilter.indices(categories:[nil,"a","b","a"],known:["a"]),[1,3])
        XCTAssertEqual(WeightedTrendFilter.indices(categories:["a"],known:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(WeightedTrendFilter.indices(categories: [], known: ["a"]), [])
    XCTAssertEqual(WeightedTrendFilter.indices(categories: ["a", "a", nil, "b"], known: ["a", "b"]), [0, 1, 3])
    XCTAssertEqual(WeightedTrendFilter.indices(categories: ["a", "b"], known: ["c"]), [])
}
}
