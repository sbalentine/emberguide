import XCTest
@testable import EmberGuideCore
final class ParityReviewQueueTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewQueue.indices([(low: true, reviewed: false, hidden: false, time: 0, course: "A", title: "b"), (low: true, reviewed: false, hidden: false, time: nil, course: "A", title: "a"), (low: true, reviewed: false, hidden: false, time: 5, course: "B", title: "a")]), [2, 1, 0]) }
    func testBoundary1() { XCTAssertEqual(ReviewQueue.indices([(low: true, reviewed: false, hidden: true, time: 9, course: "A", title: "a"), (low: true, reviewed: false, hidden: false, time: 3, course: "A", title: "a"), (low: true, reviewed: true, hidden: false, time: 9, course: "B", title: "a"), (low: true, reviewed: false, hidden: false, time: 3, course: "A", title: "b")]), [1, 3]) }
}
