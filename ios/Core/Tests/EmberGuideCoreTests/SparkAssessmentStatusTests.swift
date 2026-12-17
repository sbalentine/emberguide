import XCTest
@testable import EmberGuideCore
final class SparkAssessmentStatusTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssessmentStatus.indices(status:["Graded 4","Submitted late","Missing","graded"]),[2,3])
        XCTAssertEqual(SparkAssessmentStatus.indices(status:[]),[])
    }
    func testEdgeCase() {
    let labels = ["Graded 1", "in review", "Submitted 2", "ungraded"]
    XCTAssertEqual(SparkAssessmentStatus.indices(status: labels), [1, 3])
    XCTAssertTrue(SparkAssessmentStatus.indices(status: ["Graded", "Submitted"]).isEmpty)
}
}
