import XCTest
@testable import EmberGuideCore
final class ParityReviewActionConflictTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewActionConflict.error(required:false, hidden:false, changed:true), "That grade no longer requires review. Reload the dashboard.") }
    func testBoundary1() { XCTAssertEqual(ReviewActionConflict.error(required:true, hidden:true, changed:false), "That assignment is hidden. Reload the dashboard.") }
}
