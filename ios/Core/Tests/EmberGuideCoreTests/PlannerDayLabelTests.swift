import XCTest
@testable import EmberGuideCore
final class PlannerDayLabelTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerDayLabel.text(nil,today:Date(timeIntervalSince1970:0),zone:.gmt),"No due date")
        XCTAssertEqual(PlannerDayLabel.text(Date(timeIntervalSince1970:86400),today:Date(timeIntervalSince1970:1),zone:.gmt),"Tomorrow")
        XCTAssertEqual(PlannerDayLabel.text(Date(timeIntervalSince1970:172800),today:Date(timeIntervalSince1970:1),zone:.gmt),"Saturday, January 3")
    }
    func testEdgeCase() {
    let result = PlannerDayLabel.text(Date(timeIntervalSince1970: 1), today: Date(timeIntervalSince1970: 0), zone: .gmt)
    XCTAssertEqual(result, "Today")
}
}
