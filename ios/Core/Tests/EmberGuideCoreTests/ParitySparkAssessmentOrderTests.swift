import XCTest
@testable import EmberGuideCore
final class ParitySparkAssessmentOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssessmentOrder.indices(ranks:[-1,3,-1,0]), [0,2,3,1]) }
    func testBoundary1() { XCTAssertEqual(SparkAssessmentOrder.indices(ranks:[5,5,2,2,5]), [2,3,0,1,4]) }
}
