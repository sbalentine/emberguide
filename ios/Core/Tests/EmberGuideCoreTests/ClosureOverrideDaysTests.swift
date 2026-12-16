import XCTest
@testable import EmberGuideCore
final class ClosureOverrideDaysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureOverrideDays.days(overrides:["2026-03-01":"school","2026-04-01":"no_school","2026-01-01":"no_school"]),["2026-01-01","2026-04-01"])
        XCTAssertEqual(ClosureOverrideDays.days(overrides:[:]),[])
    }
    func testEdgeCase() {
    let overrides = ["2026-05-02": "no_school", "2026-05-01": "no_school", "2026-05-03": "school"]
    XCTAssertEqual(ClosureOverrideDays.days(overrides: overrides), ["2026-05-01", "2026-05-02"])
}
}
