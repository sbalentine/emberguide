import XCTest
@testable import EmberGuideCore
final class ParityFeedJournalWindowTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(FeedJournalWindow.rows(existing:[["id":"3"]],added:[["type":"a"],["type":"b"]],next:5,limit:4), [["id":"3"],["type":"a","id":"5"],["type":"b","id":"6"]]) }
    func testBoundary1() { XCTAssertEqual(FeedJournalWindow.rows(existing:[],added:[["type":"a"],["type":"b"]],next:1,limit:1), [["type":"b","id":"2"]]) }
}
