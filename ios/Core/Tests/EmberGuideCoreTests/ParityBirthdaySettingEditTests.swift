import XCTest
@testable import EmberGuideCore
final class ParityBirthdaySettingEditTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BirthdaySettingEdit.selection(month:12, day:31), [12, 31]) }
    func testBoundary1() { XCTAssertNil(BirthdaySettingEdit.selection(month:0, day:15)) }
}
