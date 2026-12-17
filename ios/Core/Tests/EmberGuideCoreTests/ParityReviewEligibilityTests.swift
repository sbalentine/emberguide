import XCTest
@testable import EmberGuideCore
final class ParityReviewEligibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewEligibility.needsReview(score:34.999, possible:50, excused:false, omitted:false), true) }
    func testBoundary1() { XCTAssertEqual(ReviewEligibility.needsReview(score:35, possible:50, excused:false, omitted:true), false) }
}
