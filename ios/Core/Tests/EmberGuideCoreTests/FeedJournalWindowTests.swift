import XCTest
@testable import EmberGuideCore
final class FeedJournalWindowTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedJournalWindow.rows(existing:[["id":"1"]],added:[["id":"9"],["type":"x"]],next:2,limit:2),[["id":"2"],["type":"x","id":"3"]])
        XCTAssertEqual(FeedJournalWindow.rows(existing:[],added:[],next:1,limit:4),[])
    }
    func testEdgeCase() {
    let merged = FeedJournalWindow.rows(existing: [["id": "1"], ["id": "2"]], added: [["type": "a"]], next: 7, limit: 3)
    XCTAssertEqual(merged, [["id": "1"], ["id": "2"], ["type": "a", "id": "7"]])
    let trimmed = FeedJournalWindow.rows(existing: [["id": "1"], ["id": "2"], ["id": "3"]], added: [["type": "b"]], next: 9, limit: 2)
    XCTAssertEqual(trimmed, [["id": "3"], ["type": "b", "id": "9"]])
    let untouched = FeedJournalWindow.rows(existing: [["id": "0"]], added: [], next: 4, limit: 2)
    XCTAssertEqual(untouched, [["id": "0"]])
    let zeroed = FeedJournalWindow.rows(existing: [["id": "0"]], added: [["id": "5"]], next: 6, limit: 0)
    XCTAssertEqual(zeroed, [])
}
}
