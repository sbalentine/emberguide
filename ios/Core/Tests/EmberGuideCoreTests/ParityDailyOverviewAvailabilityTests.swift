import XCTest
@testable import EmberGuideCore
final class ParityDailyOverviewAvailabilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyOverviewAvailability.state(day:"A", today:"A", generated:nil, now:0, hasOverview:false, hasError:true), "error") }
    func testBoundary1() { XCTAssertEqual(DailyOverviewAvailability.state(day:"B", today:"A", generated:0, now:0, hasOverview:true, hasError:false), "waiting") }
}
