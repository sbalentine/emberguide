import XCTest
@testable import EmberGuideCore
final class SparkAssessmentRankTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssessmentRank.rank(delta:-1,day:"= today"),2)
        XCTAssertEqual(SparkAssessmentRank.rank(delta:nil,day:"Fri = tomorrow"),1)
        XCTAssertEqual(SparkAssessmentRank.rank(delta:0,day:""),0)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkAssessmentRank.rank(delta: 0, day: "= tomorrow"), 0)
}
}
