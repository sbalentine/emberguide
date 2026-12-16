import XCTest
@testable import EmberGuideCore
final class CalendarEventEligibilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarEventEligibility.indices(rows:[(nil,"A"),(0,""),(0,"B")]),[2])
        XCTAssertEqual(CalendarEventEligibility.indices(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(Int?, String)] = [(nil, "Skip"), (5, "Keep"), (nil, ""), (7, "Also keep")]
    XCTAssertEqual(CalendarEventEligibility.indices(rows: rows), [1, 3])
}
}
