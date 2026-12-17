import XCTest
@testable import EmberGuideCore
final class ParityCalendarExclusionImpactTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarExclusionImpact.matches(rows:[("Morning","Session","Room 1")], keywords:[""]), []) }
    func testBoundary1() { XCTAssertEqual(CalendarExclusionImpact.matches(rows:[("Morning","Session","Room 1")], keywords:["morning session"]), [0]) }
}
