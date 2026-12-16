import XCTest
@testable import EmberGuideCore
final class ParityCalendarKeywordDraftTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarKeywordDraft.normalized(rows: ["red, blue\nred"]), ["red","blue"]) }
    func testBoundary1() { XCTAssertEqual(CalendarKeywordDraft.normalized(rows: ["abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij"]), ["abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij"]) }
}
