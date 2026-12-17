import XCTest
@testable import EmberGuideCore
final class CalendarFilterTests: XCTestCase {
    func testContract() {
        XCTAssertFalse(CalendarFilter.visible("Break",nil,"Gym",["gym"]))
        XCTAssertTrue(CalendarFilter.visible("Exam",nil,nil,[]))
        XCTAssertFalse(CalendarFilter.visible("Exam","Closed",nil,["CLOSE"]))
    }
    func testEdgeCase() {
    XCTAssertTrue(CalendarFilter.visible("Study", "Group", "Library", ["lunch"]))
    XCTAssertFalse(CalendarFilter.visible("Lunch", "Break", "Cafeteria", ["lunch"]))
}
}
