import XCTest
@testable import EmberGuideCore
final class ParitySchoolDayRosterTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolDayRoster.days(weekdays:[true,false,true], closures:[], overrides:[1:true]), [0,1,2]) }
    func testBoundary1() { XCTAssertEqual(SchoolDayRoster.days(weekdays:[true,true], closures:[0,5], overrides:[:]), [1]) }
}
