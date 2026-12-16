import XCTest
@testable import EmberGuideCore
final class ParityCalendarFeedChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarFeedChanges.diff(old:["a":"1","b":"2","c":"3"], fresh:["b":"2","a":"1"]), [[],[],["c"]]) }
    func testBoundary1() { XCTAssertEqual(CalendarFeedChanges.diff(old:[:], fresh:["evt2":"Tue 10:00","evt1":"Mon 9:00"]), [["evt1","evt2"],[],[]]) }
}
