import XCTest
@testable import EmberGuideCore
final class SparkRecentGradeOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkRecentGradeOrder.indices(stamps:["a","c","b","c",nil],limit:3),[3,1,2])
        XCTAssertEqual(SparkRecentGradeOrder.indices(stamps:[nil],limit:0),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkRecentGradeOrder.indices(stamps: ["b", "a", "b"], limit: 2), [2, 0])
}
}
