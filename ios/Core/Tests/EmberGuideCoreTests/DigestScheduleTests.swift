import XCTest
@testable import EmberGuideCore
final class DigestScheduleTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestSchedule.due(backup:true,enabled:true,hour:3,sentToday:false,attemptedToday:false),true)
        XCTAssertEqual(DigestSchedule.due(backup:false,enabled:true,hour:6,sentToday:false,attemptedToday:true),false)
        XCTAssertEqual(DigestSchedule.due(backup:false,enabled:true,hour:6,sentToday:true,attemptedToday:false),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestSchedule.due(backup: true, enabled: false, hour: 3, sentToday: false, attemptedToday: false), false)
    XCTAssertEqual(DigestSchedule.due(backup: true, enabled: true, hour: 6, sentToday: false, attemptedToday: false), false)
    XCTAssertEqual(DigestSchedule.due(backup: false, enabled: true, hour: 3, sentToday: false, attemptedToday: false), false)
    XCTAssertEqual(DigestSchedule.due(backup: false, enabled: true, hour: 6, sentToday: false, attemptedToday: false), true)
}
}
