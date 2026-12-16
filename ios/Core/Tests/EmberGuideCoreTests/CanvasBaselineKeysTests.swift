import XCTest
@testable import EmberGuideCore
final class CanvasBaselineKeysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CanvasBaselineKeys.missing(keys:["canvas_score","canvas_points_possible","canvas_graded_at"]),false)
        XCTAssertEqual(CanvasBaselineKeys.missing(keys:["canvas_score","canvas_points_possible"]),true)
    }
    func testEdgeCase() {
    XCTAssertTrue(CanvasBaselineKeys.missing(keys: []))
}
}
