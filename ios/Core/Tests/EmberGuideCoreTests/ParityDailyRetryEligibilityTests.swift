import XCTest
@testable import EmberGuideCore
final class ParityDailyRetryEligibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyRetryEligibility.allowed(force:false, hour:6, ready:false, attempts:3, elapsed:5000), false) }
    func testBoundary1() { XCTAssertEqual(DailyRetryEligibility.allowed(force:false, hour:23, ready:false, attempts:0, elapsed:nil), true) }
}
