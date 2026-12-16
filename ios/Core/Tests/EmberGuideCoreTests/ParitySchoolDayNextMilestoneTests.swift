import XCTest
@testable import EmberGuideCore
final class ParitySchoolDayNextMilestoneTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolDayNextMilestone.day(days:[4,8,12,16,20], percent:30), 8) }
    func testBoundary1() { XCTAssertEqual(SchoolDayNextMilestone.day(days:[1,3,5,7,9,11], percent:90), 11) }
}
