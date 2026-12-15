import XCTest
@testable import EmberGuideCore
final class PlannerClockTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerClock.text(nil,zone:.gmt),"")
        XCTAssertEqual(PlannerClock.text(Date(timeIntervalSince1970:0),zone:.gmt),"12:00 AM")
        XCTAssertEqual(PlannerClock.text(Date(timeIntervalSince1970:46860),zone:.gmt),"1:01 PM")
    }
    func testEdgeCase() {
    XCTAssertEqual(PlannerClock.text(Date(timeIntervalSince1970: 43200), zone: .gmt), "12:00 PM")
}
}
