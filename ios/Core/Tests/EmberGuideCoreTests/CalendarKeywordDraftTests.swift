import XCTest
@testable import EmberGuideCore
final class CalendarKeywordDraftTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarKeywordDraft.normalized(rows:[" A ","A","a","  "]),["A","a"])
        XCTAssertEqual(CalendarKeywordDraft.normalized(rows:[]),[])
    }
    func testEdgeCase() {
    let long = String(repeating: "k", count: 81)
    XCTAssertNil(CalendarKeywordDraft.normalized(rows: [long]))
    let many = (1...26).map { "k\($0)" }
    XCTAssertNil(CalendarKeywordDraft.normalized(rows: many))
    XCTAssertEqual(CalendarKeywordDraft.normalized(rows: ["A", "A", "B"]), ["A", "B"])
}
}
