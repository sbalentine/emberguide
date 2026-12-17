import XCTest
@testable import EmberGuideCore
final class DailyRetryEligibilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyRetryEligibility.allowed(force:false,hour:5,ready:false,attempts:2,elapsed:1200),true)
        XCTAssertEqual(DailyRetryEligibility.allowed(force:false,hour:5,ready:false,attempts:1,elapsed:1199),false)
        XCTAssertEqual(DailyRetryEligibility.allowed(force:true,hour:0,ready:true,attempts:3,elapsed:1),true)
    }
    func testEdgeCase() {
    XCTAssertEqual(DailyRetryEligibility.allowed(force: false, hour: 4, ready: false, attempts: 0, elapsed: nil), false)
    XCTAssertEqual(DailyRetryEligibility.allowed(force: false, hour: 5, ready: true, attempts: 0, elapsed: 99999), false)
    XCTAssertEqual(DailyRetryEligibility.allowed(force: false, hour: 5, ready: false, attempts: 3, elapsed: 99999), false)
    XCTAssertEqual(DailyRetryEligibility.allowed(force: false, hour: 5, ready: false, attempts: 2, elapsed: 1200), true)
    XCTAssertEqual(DailyRetryEligibility.allowed(force: true, hour: 0, ready: true, attempts: 3, elapsed: 1), true)
}
}
