import XCTest
@testable import EmberGuideCore
final class CalendarKeywordErrorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarKeywordError.message(keywords:Array(repeating:"x",count:26)),"Add no more than 25 excluded keywords")
        XCTAssertEqual(CalendarKeywordError.message(keywords:[String(repeating:"x",count:81)]),"Excluded keywords must be 80 characters or fewer")
        XCTAssertNil(CalendarKeywordError.message(keywords:[]))
    }
    func testEdgeCase() {
    let boundaryKeyword = String(repeating: "k", count: 80)
    XCTAssertNil(CalendarKeywordError.message(keywords: [boundaryKeyword]))
    XCTAssertEqual(CalendarKeywordError.message(keywords: Array(repeating: "ok", count: 25)), nil)
}
}
