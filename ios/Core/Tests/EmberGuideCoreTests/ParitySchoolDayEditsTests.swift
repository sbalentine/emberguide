import XCTest
@testable import EmberGuideCore
final class ParitySchoolDayEditsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolDayEdits.valid(["2026-3-2":"school"], start: "2026-01-01", end: "2026-06-01"), false) }
    func testBoundary1() { XCTAssertEqual(SchoolDayEdits.valid([:], start: "2026-01-01", end: "2026-06-01"), true) }
}
