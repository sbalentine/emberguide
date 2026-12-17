import XCTest
@testable import EmberGuideCore
final class ParitySchoolDaysRemainingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolDaysRemaining.remaining(days:[9,7,5], today:5), [5,7,9]) }
    func testBoundary1() { XCTAssertEqual(SchoolDaysRemaining.remaining(days:[2,4], today:1), [2,4]) }
}
