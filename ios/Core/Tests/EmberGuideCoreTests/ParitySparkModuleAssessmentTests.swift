import XCTest
@testable import EmberGuideCore
final class ParitySparkModuleAssessmentTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkModuleAssessment.eligible(delta:0, status:"Graded"), false) }
    func testBoundary1() { XCTAssertEqual(SparkModuleAssessment.eligible(delta:nil, status:""), true) }
}
