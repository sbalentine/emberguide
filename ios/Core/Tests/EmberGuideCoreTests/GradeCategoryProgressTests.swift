import XCTest
@testable import EmberGuideCore
final class GradeCategoryProgressTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeCategoryProgress.counts(ids:["a","b"],graded:[1,1,2],mapping:[1:"a"]),["a":1,"b":0])
        XCTAssertEqual(GradeCategoryProgress.counts(ids:[],graded:[2],mapping:[:]),[:])
    }
    func testEdgeCase() {
    let result = GradeCategoryProgress.counts(ids: ["a", "b", "c"], graded: [3, 3, 3], mapping: [3: "b"])
    XCTAssertEqual(result, ["a": 0, "b": 1, "c": 0])
}
}
