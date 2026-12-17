import XCTest
@testable import EmberGuideCore
final class ParityCalendarLinesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarLines.unfold("A\n "), ["A"]) }
    func testBoundary1() { XCTAssertEqual(CalendarLines.unfold("\n A\nB"), ["A","B"]) }
}
