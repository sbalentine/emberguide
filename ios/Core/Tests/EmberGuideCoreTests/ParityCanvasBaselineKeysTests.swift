import XCTest
@testable import EmberGuideCore
final class ParityCanvasBaselineKeysTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CanvasBaselineKeys.missing(keys:["canvas_graded_at","canvas_points_possible","canvas_score"]), false) }
    func testBoundary1() { XCTAssertEqual(CanvasBaselineKeys.missing(keys:["canvas_score","canvas_feedback_comment"]), true) }
}
