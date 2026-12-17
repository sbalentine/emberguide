import XCTest
@testable import EmberGuideCore
final class ParityDigestScheduleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestSchedule.due(backup:true, enabled:true, hour:3, sentToday:true, attemptedToday:false), false) }
    func testBoundary1() { XCTAssertEqual(DigestSchedule.due(backup:false, enabled:false, hour:6, sentToday:false, attemptedToday:false), false) }
}
