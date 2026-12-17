import XCTest
@testable import EmberGuideCore
final class PlannerCommentUpdatesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerCommentUpdates.unread(latest:[2:7,3:9,1:5],seen:[1:5,3:8]),[3,2])
        XCTAssertEqual(PlannerCommentUpdates.unread(latest:[:],seen:[:]),[])
    }
    func testEdgeCase() {
    let result = PlannerCommentUpdates.unread(latest: [7: 3, 8: 3, 5: 9], seen: [7: 3])
    XCTAssertEqual(result, [5, 8])
    XCTAssertEqual(PlannerCommentUpdates.unread(latest: [1: 1], seen: [1: 1]), [])
}
}
