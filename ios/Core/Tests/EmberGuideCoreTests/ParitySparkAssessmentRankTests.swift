import XCTest
@testable import EmberGuideCore
final class ParitySparkAssessmentRankTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssessmentRank.rank(delta:1, day:"Mon = today"), 1) }
    func testBoundary1() { XCTAssertEqual(SparkAssessmentRank.rank(delta:nil, day:"Sat"), 2) }
}
