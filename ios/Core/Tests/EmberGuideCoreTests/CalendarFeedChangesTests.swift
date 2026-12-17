import XCTest
@testable import EmberGuideCore
final class CalendarFeedChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarFeedChanges.diff(old:["a":"old","b":"same","c":"x"],fresh:["a":"new","b":"same","d":"y"]),[["d"],["a"],["c"]])
        XCTAssertEqual(CalendarFeedChanges.diff(old:[:],fresh:[:]),[[],[],[]])
    }
    func testEdgeCase() {
        let result = CalendarFeedChanges.diff(old: ["a": "1", "b": "2", "c": "3"], fresh: ["b": "2", "c": "9", "d": "4"])
        XCTAssertEqual(result, [["d"], ["c"], ["a"]])
    }
}
