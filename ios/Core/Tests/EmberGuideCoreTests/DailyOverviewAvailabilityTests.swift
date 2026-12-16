import XCTest
@testable import EmberGuideCore
final class DailyOverviewAvailabilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyOverviewAvailability.state(day:"A",today:"A",generated:3,now:3,hasOverview:true,hasError:true),"ready")
        XCTAssertEqual(DailyOverviewAvailability.state(day:"A",today:"B",generated:1,now:2,hasOverview:true,hasError:true),"waiting")
        XCTAssertEqual(DailyOverviewAvailability.state(day:"A",today:"A",generated:3,now:2,hasOverview:true,hasError:true),"error")
    }
    func testEdgeCase() {
    XCTAssertEqual(DailyOverviewAvailability.state(day: "A", today: "A", generated: nil, now: 5, hasOverview: true, hasError: false), "waiting")
}
}
