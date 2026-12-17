import XCTest
@testable import EmberGuideCore
final class ParityAttendanceOverridesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(AttendanceOverrides.school(weekday:true, closed:false, override:nil), true) }
    func testBoundary1() { XCTAssertEqual(AttendanceOverrides.school(weekday:true, closed:false, override:""), false) }
}
