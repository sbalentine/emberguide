import XCTest
@testable import EmberGuideCore
final class ParityScoreStreakTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScoreStreak.count([(89.94, 100), (90, 100)], threshold: 90), 0) }
    func testBoundary1() { XCTAssertEqual(ScoreStreak.count([(10, 10), (9, 10), (3, 0), (10, 10)], threshold: 80), 2) }
}
