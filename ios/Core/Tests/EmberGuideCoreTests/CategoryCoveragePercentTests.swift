import XCTest
@testable import EmberGuideCore
final class CategoryCoveragePercentTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryCoveragePercent.percent(graded:[1,2,2,3],assigned:[1:"a",2:"b"],active:["a"]),33.3)
        XCTAssertNil(CategoryCoveragePercent.percent(graded:[],assigned:[:],active:[]))
    }
    func testEdgeCase() {
        XCTAssertEqual(CategoryCoveragePercent.percent(graded: [4, 4, 5], assigned: [4: "a", 5: "b"], active: ["a", "b"]), 100.0)
    }
}
