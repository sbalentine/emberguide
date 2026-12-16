import XCTest
@testable import EmberGuideCore
final class ParityBirthdayDayOptionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BirthdayDayOptions.days(month:4), 30) }
    func testBoundary1() { XCTAssertEqual(BirthdayDayOptions.days(month:-1), 0) }
}
