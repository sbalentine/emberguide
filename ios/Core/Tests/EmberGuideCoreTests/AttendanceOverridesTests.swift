import XCTest
@testable import EmberGuideCore
final class AttendanceOverridesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(AttendanceOverrides.school(weekday:false,closed:true,override:"school"),true)
        XCTAssertEqual(AttendanceOverrides.school(weekday:true,closed:false,override:"no_school"),false)
        XCTAssertEqual(AttendanceOverrides.school(weekday:true,closed:true,override:nil),false)
    }
    func testEdgeCase() {
    // An unrecognized override string is not "school", so it is not a school day.
    XCTAssertFalse(AttendanceOverrides.school(weekday: true, closed: false, override: "holiday"))
    // Without an override, a weekend day is never a school day.
    XCTAssertFalse(AttendanceOverrides.school(weekday: false, closed: false, override: nil))
    // A manual "school" override wins even on a closed weekend day.
    XCTAssertTrue(AttendanceOverrides.school(weekday: false, closed: true, override: "school"))
}
}
