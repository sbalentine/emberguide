import XCTest
@testable import EmberGuideCore
final class BirthdaySettingEditTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BirthdaySettingEdit.selection(month:2,day:29),[2,29])
        XCTAssertNil(BirthdaySettingEdit.selection(month:4,day:31))
        XCTAssertEqual(BirthdaySettingEdit.selection(month:nil,day:nil),[])
    }
    func testEdgeCase() {
    XCTAssertNil(BirthdaySettingEdit.selection(month: 2, day: 30))
    XCTAssertEqual(BirthdaySettingEdit.selection(month: 2, day: 29), [2, 29])
}
}
