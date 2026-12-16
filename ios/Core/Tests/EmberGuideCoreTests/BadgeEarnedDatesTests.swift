import XCTest
@testable import EmberGuideCore
final class BadgeEarnedDatesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeEarnedDates.dates(group:"a",goals:[2,3,4],earned:["a-3":"today","b-4":"then"]),[nil,"today",nil])
        XCTAssertEqual(BadgeEarnedDates.dates(group:"x",goals:[],earned:[:]),[])
    }
    func testEdgeCase() {
    let ledger = ["a-5": "2026-01-02T00:00:00Z", "b-2": "2026-01-01T00:00:00Z"]
    let dates = BadgeEarnedDates.dates(group: "a", goals: [5, 5, 2], earned: ledger)
    XCTAssertEqual(dates.count, 3)
    XCTAssertEqual(dates[0], "2026-01-02T00:00:00Z")
    XCTAssertNil(dates[2])
}
}
