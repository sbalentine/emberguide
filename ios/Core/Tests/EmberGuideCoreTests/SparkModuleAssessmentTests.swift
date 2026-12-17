import XCTest
@testable import EmberGuideCore
final class SparkModuleAssessmentTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkModuleAssessment.eligible(delta:0,status:nil),true)
        XCTAssertEqual(SparkModuleAssessment.eligible(delta:nil,status:"Submitted"),false)
        XCTAssertEqual(SparkModuleAssessment.eligible(delta:-1,status:"Late"),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkModuleAssessment.eligible(delta: 3600, status: "submitted"), true)
}
}
