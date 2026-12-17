import XCTest
@testable import EmberGuideCore
final class SparkAssessmentKeyTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssessmentKey.key(text:" Quiz #2: Algebra! "),"quiz 2 algebra")
        XCTAssertEqual(SparkAssessmentKey.key(text:"???"),"")
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkAssessmentKey.key(text: "  Lap 4 --  Quiz #7  "), "lap 4 quiz 7")
        XCTAssertEqual(SparkAssessmentKey.key(text: "Ünïcode"), "n code")
        XCTAssertTrue(SparkAssessmentKey.key(text: "   ").isEmpty)
        XCTAssertEqual(SparkAssessmentKey.key(text: SparkAssessmentKey.key(text: "Algebra #2!")), "algebra 2")
    }
}
