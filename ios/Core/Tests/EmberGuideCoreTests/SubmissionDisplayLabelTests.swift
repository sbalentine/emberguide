import XCTest
@testable import EmberGuideCore
final class SubmissionDisplayLabelTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionDisplayLabel.label(style:"graded",score:"5/8"),"Graded · 5/8")
        XCTAssertEqual(SubmissionDisplayLabel.label(style:"late-status",score:""),"Submitted late")
        XCTAssertEqual(SubmissionDisplayLabel.label(style:"missing-status",score:""),"Missing")
        XCTAssertEqual(SubmissionDisplayLabel.label(style:"submitted",score:""),"Submitted")
    }
    func testEdgeCase() {
    XCTAssertEqual(SubmissionDisplayLabel.label(style: "graded", score: "12/20"), "Graded · 12/20")
}
}
