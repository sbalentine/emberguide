import XCTest
@testable import EmberGuideCore
final class FeedNewCommentsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedNewComments.changes(old:["1"],comments:[["id":"1"],["id":"2","comment":"Good","extra":"x"]]),[["comment_id":"2","comment":"Good"]])
        XCTAssertEqual(FeedNewComments.changes(old:nil,comments:[["id":"3"]]),[])
    }
    func testEdgeCase() {
    let added = FeedNewComments.changes(old: ["7"], comments: [["id": "8", "comment": "Nice", "author_name": "Ada"]])
    XCTAssertEqual(added, [["comment_id": "8", "comment": "Nice", "author_name": "Ada"]])
    XCTAssertEqual(FeedNewComments.changes(old: ["8"], comments: [["id": "8", "comment": "Nice"]]), [])
    XCTAssertEqual(FeedNewComments.changes(old: [], comments: [["id": "9"]]), [["comment_id": "9"]])
    XCTAssertEqual(FeedNewComments.changes(old: ["1", "2"], comments: [["id": "2"], ["id": "3", "author_name": "Bo"]]),
                   [["comment_id": "3", "author_name": "Bo"]])
}
}
