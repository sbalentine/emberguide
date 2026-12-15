import XCTest
@testable import EmberGuideCore
final class JournalRetentionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalRetention.ids([1,2],nextID:3,incoming:3,limit:3),[3,4,5])
        XCTAssertEqual(JournalRetention.ids([1,2],nextID:3,incoming:0,limit:1),[1,2])
    }
    func testEdgeCase() {
    XCTAssertEqual(JournalRetention.ids([7], nextID: 8, incoming: 2, limit: 2), [8, 9])
}
}
