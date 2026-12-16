import XCTest
@testable import EmberGuideCore
final class ParitySparkAssessmentStatusTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssessmentStatus.indices(status:["Not Graded", "Submitted 3", "missing"]), [0,2]) }
    func testBoundary1() { XCTAssertEqual(SparkAssessmentStatus.indices(status:["", "Graded 1"]), [0]) }
}
