import XCTest
@testable import EmberGuideCore
final class DailyAttemptCounterTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyAttemptCounter.next(previousDay:"a",today:"b",attempts:3),1)
        XCTAssertEqual(DailyAttemptCounter.next(previousDay:"a",today:"a",attempts:1),2)
    }
    func testEdgeCase() {
    XCTAssertEqual(DailyAttemptCounter.next(previousDay: "2024-06-01", today: "2024-06-01", attempts: 0), 1)
    XCTAssertEqual(DailyAttemptCounter.next(previousDay: nil, today: "2024-06-02", attempts: 9), 1)
}
}
