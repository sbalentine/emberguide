import XCTest
@testable import EmberGuideCore
final class ParityOnTimeStreakTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(OnTimeStreak.length([(due: 4, excused: false, submitted: true, late: false, missing: false), (due: 6, excused: false, submitted: true, late: false, missing: false), (due: 8, excused: true, submitted: true, late: false, missing: false), (due: 5, excused: false, submitted: true, late: false, missing: false)]), 3) }
    func testBoundary1() { XCTAssertEqual(OnTimeStreak.length([(due: 9, excused: false, submitted: true, late: false, missing: true), (due: 10, excused: false, submitted: true, late: false, missing: false), (due: 8, excused: false, submitted: true, late: false, missing: false), (due: 7, excused: false, submitted: true, late: false, missing: false)]), 1) }
}
