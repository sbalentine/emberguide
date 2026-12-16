import XCTest
@testable import EmberGuideCore
final class SubmissionStatusGlyphTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionStatusGlyph.icon(style:"missing-status"),"!")
        XCTAssertEqual(SubmissionStatusGlyph.icon(style:"graded"),"✓")
        XCTAssertEqual(SubmissionStatusGlyph.icon(style:"not-submitted"),"○")
        XCTAssertEqual(SubmissionStatusGlyph.icon(style:"late-status"),"✓")
    }
    func testEdgeCase() {
    XCTAssertEqual(SubmissionStatusGlyph.icon(style: "submitted"), "✓")
    XCTAssertEqual(SubmissionStatusGlyph.icon(style: ""), "○")
}
}
