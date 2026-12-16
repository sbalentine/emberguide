import XCTest
@testable import EmberGuideCore
final class SparkAssessmentOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssessmentOrder.indices(ranks:[2,0,1,0]),[1,3,2,0])
        XCTAssertEqual(SparkAssessmentOrder.indices(ranks:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkAssessmentOrder.indices(ranks: [1, 1, 1]), [0, 1, 2])
}
}
