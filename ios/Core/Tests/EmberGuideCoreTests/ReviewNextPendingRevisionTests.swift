import XCTest
@testable import EmberGuideCore
final class ReviewNextPendingRevisionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewNextPendingRevision.next(ordered:[1,2,3],reviewed:[3],after:2),1)
        XCTAssertNil(ReviewNextPendingRevision.next(ordered:[1],reviewed:[1],after:nil))
    }
    func testEdgeCase() {
        XCTAssertEqual(ReviewNextPendingRevision.next(ordered: [5, 6, 7], reviewed: [], after: 7), 5)
    }
}
