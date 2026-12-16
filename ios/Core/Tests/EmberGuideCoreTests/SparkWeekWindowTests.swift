import XCTest
@testable import EmberGuideCore
final class SparkWeekWindowTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkWeekWindow.indices(seconds:[nil,-1,604800,0,604801]),[3,2])
        XCTAssertEqual(SparkWeekWindow.indices(seconds:[1,1]),[0,1])
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkWeekWindow.indices(seconds: [604800, 0, 604800]), [1, 0, 2])
}
}
