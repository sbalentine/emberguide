import XCTest
@testable import EmberGuideCore
final class ParityCalendarUntilCutoffTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarUntilCutoff.days(candidates:[7,7,8], until:7, countProvided:false), [7,7]) }
    func testBoundary1() { XCTAssertEqual(CalendarUntilCutoff.days(candidates:[], until:5, countProvided:false), []) }
}
