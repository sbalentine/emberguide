import XCTest
@testable import EmberGuideCore
final class ParityCalendarSnapshotRowsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarSnapshotRows.events(feed:"a", cached:"a", prior:["x"], fresh:["y"]), ["y"]) }
    func testBoundary1() { XCTAssertEqual(CalendarSnapshotRows.events(feed:"a", cached:"a", prior:[], fresh:nil), []) }
}
