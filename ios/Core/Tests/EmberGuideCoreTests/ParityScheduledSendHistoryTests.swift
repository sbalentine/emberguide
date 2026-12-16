import XCTest
@testable import EmberGuideCore
final class ParityScheduledSendHistoryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduledSendHistory.dates(stored:[:]), [:]) }
    func testBoundary1() { XCTAssertEqual(ScheduledSendHistory.dates(stored:["last_digest_sent_on":"2024-03-05"]), ["last_digest_sent_on":"2024-03-05"]) }
}
