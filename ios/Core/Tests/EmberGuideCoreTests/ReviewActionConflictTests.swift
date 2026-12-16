import XCTest
@testable import EmberGuideCore
final class ReviewActionConflictTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewActionConflict.error(required:false,hidden:true,changed:true),"That grade no longer requires review. Reload the dashboard.")
        XCTAssertEqual(ReviewActionConflict.error(required:true,hidden:true,changed:true),"That assignment is hidden. Reload the dashboard.")
        XCTAssertNil(ReviewActionConflict.error(required:true,hidden:false,changed:false))
    }
    func testEdgeCase() {
    XCTAssertEqual(ReviewActionConflict.error(required: true, hidden: false, changed: true), "The grade changed since this page loaded. Reload it and review the current score.")
}
}
