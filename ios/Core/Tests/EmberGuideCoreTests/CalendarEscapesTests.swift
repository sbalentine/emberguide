import XCTest
@testable import EmberGuideCore
final class CalendarEscapesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarEscapes.text(nil),"")
        XCTAssertEqual(CalendarEscapes.text(" A\\,B\\NC\\;D "),"A,B\nC;D")
        XCTAssertEqual(CalendarEscapes.text("A\\\\B"),"A\\B")
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarEscapes.text("A\\NB"), "A\nB")
    XCTAssertEqual(CalendarEscapes.text("  "), "")
}
}
