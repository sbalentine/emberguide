import XCTest
@testable import EmberGuideCore
final class SparkEligibilityTests: XCTestCase {
    func testContract() {
        XCTAssertTrue(SparkEligibility.eligible(false,"submitted",nil,false))
        XCTAssertFalse(SparkEligibility.eligible(false,nil,0,false))
        XCTAssertFalse(SparkEligibility.eligible(false,"graded",nil,false))
        XCTAssertFalse(SparkEligibility.eligible(true,nil,nil,false))
    }
    func testEdgeCase() {
    // A non-nil score (even 0.0) means the submission has been scored, so it is not eligible.
    XCTAssertFalse(SparkEligibility.eligible(false, "submitted", 0.0, false))
    // A nil score with a non-graded state and no lock is eligible.
    XCTAssertTrue(SparkEligibility.eligible(false, "submitted", nil, false))
}
}
