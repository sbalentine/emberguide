import XCTest
@testable import EmberGuideCore
final class SchoolDayEditsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolDayEdits.valid(["2024-02-29":"school"],start:"2024-02-29",end:"2024-03-03"),true)
        XCTAssertEqual(SchoolDayEdits.valid(["2026-02-29":"school"],start:"2026-01-01",end:"2026-06-01"),false)
        XCTAssertEqual(SchoolDayEdits.valid(["2026-04-01":"break"],start:"2026-01-01",end:"2026-06-01"),false)
    }
    func testEdgeCase() {
    XCTAssertFalse(SchoolDayEdits.valid(["2026-06-02": "school"], start: "2026-01-01", end: "2026-06-01"))
}
}
