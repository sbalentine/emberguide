import XCTest
@testable import EmberGuideCore
final class CalendarExclusionImpactTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarExclusionImpact.matches(rows:[("Math","Day","Gym"),("Lab","","")],keywords:["day gym"]),[0])
        XCTAssertEqual(CalendarExclusionImpact.matches(rows:[("X","","")],keywords:[]),[])
    }
    func testEdgeCase() {
        let rows: [(String, String, String)] = [
            ("Science Fair", "Bring projects", "Main Hall"),
            ("Staff Meeting", "", "Office")
        ]
        XCTAssertEqual(CalendarExclusionImpact.matches(rows: rows, keywords: ["MAIN"]), [0])
        XCTAssertEqual(CalendarExclusionImpact.matches(rows: rows, keywords: ["fair", "office"]), [0, 1])
        XCTAssertEqual(CalendarExclusionImpact.matches(rows: [], keywords: ["fair"]), [])
    }
}
