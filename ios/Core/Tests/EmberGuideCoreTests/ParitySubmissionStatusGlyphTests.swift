import XCTest
@testable import EmberGuideCore
final class ParitySubmissionStatusGlyphTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionStatusGlyph.icon(style:"GRADED"), "○") }
    func testBoundary1() { XCTAssertEqual(SubmissionStatusGlyph.icon(style:"Submitted late"), "○") }
}
