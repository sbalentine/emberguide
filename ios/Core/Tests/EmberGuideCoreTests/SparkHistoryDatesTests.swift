import XCTest
@testable import EmberGuideCore
final class SparkHistoryDatesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkHistoryDates.valid(created:"2026-01-01T00:00:00Z",updated:"2026-01-02T00:00:00.123456Z"),true)
        XCTAssertEqual(SparkHistoryDates.valid(created:"bad",updated:"2026-01-02T00:00:00Z"),false)
    }
    func testEdgeCase() {
    XCTAssertFalse(SparkHistoryDates.valid(created: "2026-01-02T00:00:00", updated: "2026-01-02T00:00:00Z"),
                   "a timestamp without a time zone must be rejected")
    XCTAssertTrue(SparkHistoryDates.valid(created: "2026-01-02T00:00:00.25Z", updated: "2026-01-02T00:00:00Z"),
                  "fractional seconds must be optional")
}
}
