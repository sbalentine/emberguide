import XCTest
@testable import EmberGuideCore
final class ScoreStreakTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScoreStreak.count([(8,10),(79.99,100),(7,10),(10,10)],threshold:80),2)
        XCTAssertEqual(ScoreStreak.count([(5,0)],threshold:80),0)
    }
    func testEdgeCase() {
    XCTAssertEqual(ScoreStreak.count([(10, 10), (5, 0), (9, 10)], threshold: 80), 1)
    XCTAssertEqual(ScoreStreak.count([(9, 10)], threshold: 89.95), 1)
    XCTAssertEqual(ScoreStreak.count([], threshold: 80), 0)
}
}
