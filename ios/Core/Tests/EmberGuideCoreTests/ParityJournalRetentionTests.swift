import XCTest
@testable import EmberGuideCore
final class ParityJournalRetentionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalRetention.ids([4,5,6], nextID:7, incoming:2, limit:2), [7,8]) }
    func testBoundary1() { XCTAssertEqual(JournalRetention.ids([1], nextID:2, incoming:3, limit:0), []) }
}
