import XCTest
@testable import EmberGuideCore
final class ExpiryDaysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ExpiryDays.remaining("2028-03-01",today:"2028-02-28"),2)
        XCTAssertNil(ExpiryDays.remaining("2026-02-30",today:"2026-02-28"))
        XCTAssertEqual(ExpiryDays.remaining("2026-01-01",today:"2026-01-02"),-1)
    }
    func testEdgeCase() {
    XCTAssertEqual(ExpiryDays.remaining("2024-02-29", today: "2024-02-01"), 28)
    XCTAssertEqual(ExpiryDays.remaining("2024-03-01", today: "2024-02-29"), 1)
    XCTAssertNil(ExpiryDays.remaining(nil, today: "2024-01-01"))
    XCTAssertNil(ExpiryDays.remaining("", today: "2024-01-01"))
    XCTAssertNil(ExpiryDays.remaining("2024-2-09", today: "2024-01-01"))
    XCTAssertNil(ExpiryDays.remaining("2024-02-30", today: "2024-01-01"))
    XCTAssertNil(ExpiryDays.remaining("2024-13-01", today: "2024-01-01"))
    XCTAssertNil(ExpiryDays.remaining("2024-01-01", today: "not-a-date"))
}
}
