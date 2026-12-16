import XCTest
@testable import EmberGuideCore
final class ParityPlannerDayLabelTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PlannerDayLabel.text(Date(timeIntervalSince1970:43200), today:Date(timeIntervalSince1970:86400), zone:TimeZone(secondsFromGMT:-18000)!), "Today") }
    func testBoundary1() { XCTAssertEqual(PlannerDayLabel.text(Date(timeIntervalSince1970:0), today:Date(timeIntervalSince1970:86400), zone:TimeZone(secondsFromGMT:-18000)!), "Wednesday, December 31") }
}
