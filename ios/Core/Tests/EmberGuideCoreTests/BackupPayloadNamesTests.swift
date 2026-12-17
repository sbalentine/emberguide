import XCTest
@testable import EmberGuideCore
final class BackupPayloadNamesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupPayloadNames.names(),["canvas_cache.json","manual_coursework.json","grade_overrides.json","grade_reviews.json","course_name_mappings.json","hidden_courses.json","event_journal.json","backup_settings.json","achievement_history.json","achievement_settings.json","school_calendar_settings.json","spark_history.json","spark_settings.json","student_settings.json"])
    }
    func testEdgeCase() {
    let payloadNames = BackupPayloadNames.names()
    XCTAssertEqual(payloadNames.count, 14)
    XCTAssertEqual(Set(payloadNames).count, 14, "payload names must be unique")
    XCTAssertTrue(payloadNames.allSatisfy { !$0.isEmpty && $0.hasSuffix(".json") })
    XCTAssertEqual(payloadNames.first, "canvas_cache.json")
    XCTAssertEqual(payloadNames.last, "student_settings.json")
}
}
