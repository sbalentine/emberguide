import XCTest
@testable import EmberGuideCore
final class ReviewEligibilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewEligibility.needsReview(score:69.99,possible:100,excused:false,omitted:false),true)
        XCTAssertEqual(ReviewEligibility.needsReview(score:0,possible:0,excused:false,omitted:false),false)
        XCTAssertEqual(ReviewEligibility.needsReview(score:0,possible:10,excused:true,omitted:false),false)
        XCTAssertEqual(ReviewEligibility.needsReview(score:7,possible:10,excused:false,omitted:false),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(ReviewEligibility.needsReview(score: 70.0, possible: 100, excused: false, omitted: false), false)
    XCTAssertEqual(ReviewEligibility.needsReview(score: 69.999, possible: 100, excused: false, omitted: false), true)
    XCTAssertEqual(ReviewEligibility.needsReview(score: nil, possible: 100, excused: false, omitted: false), false)
    XCTAssertEqual(ReviewEligibility.needsReview(score: 5, possible: 0, excused: false, omitted: true), false)
}
}
