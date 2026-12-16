import XCTest
@testable import EmberGuideCore
final class ParitySubmissionScoreTextTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionScoreText.text(score: "7.5", points: 10.0, formatted: "10.0"), "7.5/10.0") }
    func testBoundary1() { XCTAssertEqual(SubmissionScoreText.text(score: "3.5", points: -2.5, formatted: "-2.5"), "3.5") }
}
