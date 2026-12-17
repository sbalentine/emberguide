import XCTest
@testable import EmberGuideCore
final class CalendarSnapshotRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarSnapshotRows.events(feed:"a",cached:"a",prior:["x"],fresh:[]),[])
        XCTAssertEqual(CalendarSnapshotRows.events(feed:"a",cached:"a",prior:["x"],fresh:nil),["x"])
        XCTAssertEqual(CalendarSnapshotRows.events(feed:"a",cached:"b",prior:["x"],fresh:nil),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarSnapshotRows.events(feed: "", cached: "a", prior: ["x"], fresh: ["y"]), [])
    XCTAssertEqual(CalendarSnapshotRows.events(feed: "a", cached: nil, prior: ["x"], fresh: nil), [])
}
}
