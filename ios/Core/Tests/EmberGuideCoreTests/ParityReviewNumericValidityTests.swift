import XCTest
@testable import EmberGuideCore
final class ParityReviewNumericValidityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewNumericValidity.valid(score:0, possible:5), true) }
    func testBoundary1() { XCTAssertEqual(ReviewNumericValidity.valid(score:5, possible:-3), false) }
}
