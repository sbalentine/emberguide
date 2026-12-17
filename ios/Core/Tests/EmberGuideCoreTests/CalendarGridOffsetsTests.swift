import XCTest
@testable import EmberGuideCore
final class CalendarGridOffsetsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarGridOffsets.offsets(firstWeekday:1,weekStart:0,count:3),[nil,1,2,3,nil,nil,nil])
        XCTAssertEqual(CalendarGridOffsets.offsets(firstWeekday:0,weekStart:1,count:0),[])
    }
    func testEdgeCase() {
    let saturdayStart = CalendarGridOffsets.offsets(firstWeekday: 6, weekStart: 0, count: 1)
    XCTAssertEqual(saturdayStart, [nil, nil, nil, nil, nil, nil, 1])
    let aligned = CalendarGridOffsets.offsets(firstWeekday: 3, weekStart: 3, count: 1)
    XCTAssertEqual(aligned, [1, nil, nil, nil, nil, nil, nil])
    XCTAssertEqual(CalendarGridOffsets.offsets(firstWeekday: 0, weekStart: 0, count: 0), [])
}
}
