import XCTest
@testable import EmberGuideCore
final class ParityExpiryDaysTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ExpiryDays.remaining("2024-02-29", today: "2023-12-01"), 90) }
    func testBoundary1() { XCTAssertEqual(ExpiryDays.remaining("2023-03-01", today: "2024-03-01"), -366) }
}
