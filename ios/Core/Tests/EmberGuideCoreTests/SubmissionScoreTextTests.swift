import XCTest
@testable import EmberGuideCore
final class SubmissionScoreTextTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionScoreText.text(score:"4",points:0,formatted:"0"),"4")
        XCTAssertEqual(SubmissionScoreText.text(score:"5",points:8,formatted:"8"),"5/8")
        XCTAssertEqual(SubmissionScoreText.text(score:"0",points:nil,formatted:""),"0")
    }
    func testEdgeCase() {
    XCTAssertEqual(SubmissionScoreText.text(score: "7", points: -1, formatted: "-1"), "7")
}
}
