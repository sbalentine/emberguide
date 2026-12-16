import XCTest
@testable import EmberGuideCore
final class BirthdayDayOptionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BirthdayDayOptions.days(month:2),29)
        XCTAssertEqual(BirthdayDayOptions.days(month:11),30)
        XCTAssertEqual(BirthdayDayOptions.days(month:13),0)
    }
    func testEdgeCase() {
    XCTAssertEqual(BirthdayDayOptions.days(month: 1), 31)
    XCTAssertEqual(BirthdayDayOptions.days(month: 0), 0)
    XCTAssertEqual(BirthdayDayOptions.days(month: 12), 31)
}
}
