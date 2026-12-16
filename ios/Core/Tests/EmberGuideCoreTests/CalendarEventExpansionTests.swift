import XCTest
@testable import EmberGuideCore
final class CalendarEventExpansionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarEventExpansion.ranges(start:2,endExclusive:5,repeats:[12,20]),[[2,4],[12,14],[20,22]])
        XCTAssertEqual(CalendarEventExpansion.ranges(start:5,endExclusive:nil,repeats:[]),[[5,5]])
        XCTAssertEqual(CalendarEventExpansion.ranges(start:7,endExclusive:6,repeats:[10]),[[7,7],[10,10]])
    }
    func testEdgeCase() {
    let expanded = CalendarEventExpansion.ranges(start: 4, endExclusive: nil, repeats: [8, 2])
    XCTAssertEqual(expanded, [[4, 4], [8, 8], [2, 2]])
}
}
