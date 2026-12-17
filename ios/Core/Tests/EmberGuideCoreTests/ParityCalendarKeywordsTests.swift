import XCTest
@testable import EmberGuideCore
final class ParityCalendarKeywordsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarKeywords.parse("\n ,\n, \n"), []) }
    func testBoundary1() { XCTAssertEqual(CalendarKeywords.parse("school holiday, school  holiday, school holiday"), ["school holiday","school  holiday"]) }
}
