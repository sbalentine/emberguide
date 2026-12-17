import XCTest
@testable import EmberGuideCore
final class ParityReviewActionInputTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewActionInput.error(value:"", score:nil, points:2.0), "Choose whether the grade has been reviewed.") }
    func testBoundary1() { XCTAssertEqual(ReviewActionInput.error(value:"false", score:nil, points:2.0), "A valid grade is required. Reload the dashboard and try again.") }
}
