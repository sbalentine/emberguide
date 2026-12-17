import XCTest
@testable import EmberGuideCore
final class ParityDailyAttemptCounterTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyAttemptCounter.next(previousDay:"2024-06-02", today:"2024-06-03", attempts:4), 1) }
    func testBoundary1() { XCTAssertEqual(DailyAttemptCounter.next(previousDay:"2024-06-03", today:"2024-06-03", attempts:4), 5) }
}
