import XCTest
@testable import EmberGuideCore
final class CalendarLinesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarLines.unfold("ABC\r\n DEF\n\tG\rNEXT\n"), ["ABCDEFG","NEXT"])
        XCTAssertEqual(CalendarLines.unfold(""), [])
    }
    func testWhitespaceAndBlankLines() {
        XCTAssertEqual(CalendarLines.unfold("A\n\t\nB"), ["A","B"])
        XCTAssertEqual(CalendarLines.unfold("A\n\nB\n\n"), ["A","","B"])
        XCTAssertEqual(CalendarLines.unfold(" A\n  B"), [" A B"])
        XCTAssertEqual(CalendarLines.unfold("A\\nB"), ["A\\nB"])
    }
}
