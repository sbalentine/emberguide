import XCTest
@testable import EmberGuideCore
final class CalendarKeywordsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarKeywords.parse(" a, b\na, "), ["a","b"])
        XCTAssertEqual(CalendarKeywords.parse("a,,\r\n ,b"), ["a","b"])
        XCTAssertEqual(CalendarKeywords.parse(""), [])
        XCTAssertNil(CalendarKeywords.parse(String(repeating:"x",count:81)))
    }
    func testDistinctLimit() {
        let words = (1...25).map { "group\($0)" }.joined(separator: ",")
        XCTAssertEqual(CalendarKeywords.parse(words + ",group1")?.count,25)
        XCTAssertNil(CalendarKeywords.parse(words + ",group26"))
    }
}
