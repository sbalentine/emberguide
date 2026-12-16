import XCTest
@testable import EmberGuideCore
final class ParityCalendarEscapesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarEscapes.text("\\n"), "") }
    func testBoundary1() { XCTAssertEqual(CalendarEscapes.text("\\,\\n\\;"), ",\n;") }
}
