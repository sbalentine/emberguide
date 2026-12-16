import XCTest
@testable import EmberGuideCore
final class ParitySubmissionDisplayLabelTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionDisplayLabel.label(style:"not-submitted", score:"7/10"), "Not submitted") }
    func testBoundary1() { XCTAssertEqual(SubmissionDisplayLabel.label(style:"missing-status", score:"9/10"), "Missing") }
}
