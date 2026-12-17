import XCTest
@testable import EmberGuideCore
final class ParitySparkHistoryDatesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkHistoryDates.valid(created:"", updated:"2026-01-02T00:00:00Z"), false) }
    func testBoundary1() { XCTAssertEqual(SparkHistoryDates.valid(created:"2026-01-02T09:30:00+09:00", updated:"2026-01-03T00:00:00Z"), true) }
}
