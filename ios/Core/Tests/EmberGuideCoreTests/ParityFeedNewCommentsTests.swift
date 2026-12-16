import XCTest
@testable import EmberGuideCore
final class ParityFeedNewCommentsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(FeedNewComments.changes(old: ["a", "b"], comments: [["id": "b", "comment": "Again"], ["id": "c", "comment": "New", "author_name": "Cy"]]), [["comment_id": "c", "comment": "New", "author_name": "Cy"]]) }
    func testBoundary1() { XCTAssertEqual(FeedNewComments.changes(old: ["d"], comments: []), []) }
}
