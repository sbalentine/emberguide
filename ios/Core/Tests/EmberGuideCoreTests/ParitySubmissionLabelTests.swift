import XCTest
@testable import EmberGuideCore
final class ParitySubmissionLabelTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionLabel.status(true, 0.0, true, "submitted", true), "missing-status") }
    func testBoundary1() { XCTAssertEqual(SubmissionLabel.status(false, 0.0, true, "unsubmitted", true), "graded") }
}
