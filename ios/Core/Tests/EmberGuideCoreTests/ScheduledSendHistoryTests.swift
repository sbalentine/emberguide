import XCTest
@testable import EmberGuideCore
final class ScheduledSendHistoryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduledSendHistory.dates(stored:["last_daily_sent_on":"x"]),["last_backup_sent_on":"x"])
        XCTAssertEqual(ScheduledSendHistory.dates(stored:["last_backup_sent_on":"a","last_daily_sent_on":"b","last_digest_sent_on":"c"]),["last_backup_sent_on":"a","last_digest_sent_on":"c"])
    }
    func testEdgeCase() {
    let stored = ["last_daily_sent_on": "legacy"]
    let result = ScheduledSendHistory.dates(stored: stored)
    XCTAssertEqual(result["last_backup_sent_on"], "legacy")
    XCTAssertNil(result["last_digest_sent_on"])
}
}
