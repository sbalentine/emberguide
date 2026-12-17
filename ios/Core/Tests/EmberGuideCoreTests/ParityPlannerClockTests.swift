import XCTest
@testable import EmberGuideCore
final class ParityPlannerClockTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PlannerClock.text(Date(timeIntervalSince1970: 3600), zone: .gmt), "1:00 AM") }
    func testBoundary1() { XCTAssertEqual(PlannerClock.text(Date(timeIntervalSince1970: 86399), zone: .gmt), "11:59 PM") }
}
