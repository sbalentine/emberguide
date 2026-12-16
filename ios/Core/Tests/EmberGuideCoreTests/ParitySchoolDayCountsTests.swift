import XCTest
@testable import EmberGuideCore
final class ParitySchoolDayCountsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolDayCounts.summary(days:[5,1,4,2,3],today:4), [3,2,5]) }
    func testBoundary1() { XCTAssertEqual(SchoolDayCounts.summary(days:[2,4],today:10), [2,0,2]) }
}
