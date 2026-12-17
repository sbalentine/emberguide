import XCTest
@testable import EmberGuideCore
final class ParityCleanStreakTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CleanStreak.count(["1970-01-05": 0, "1970-01-02": 0, "1970-01-01": 0], asOf:Date(timeIntervalSince1970:345600)), 3) }
    func testBoundary1() { XCTAssertEqual(CleanStreak.count(["1970-01-09": 0, "1970-01-08": 0], asOf:Date(timeIntervalSince1970:691200)), 2) }
}
