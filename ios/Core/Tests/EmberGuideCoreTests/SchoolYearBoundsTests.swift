import XCTest
@testable import EmberGuideCore
final class SchoolYearBoundsTests: XCTestCase {
    func testContract() {
        XCTAssertTrue(SchoolYearBounds.valid(Date(timeIntervalSince1970:0),Date(timeIntervalSince1970:550*86400)))
        XCTAssertFalse(SchoolYearBounds.valid(Date(timeIntervalSince1970:0),Date(timeIntervalSince1970:551*86400)))
        XCTAssertFalse(SchoolYearBounds.valid(Date(timeIntervalSince1970:86400),Date(timeIntervalSince1970:0)))
    }
    func testEdgeCase() {
    let start = Date(timeIntervalSince1970: 0)
    let sameDayEnd = Date(timeIntervalSince1970: 86399)
    XCTAssertTrue(SchoolYearBounds.valid(start, sameDayEnd), "a sub-day offset stays on the same UTC day")
    let justOver = Date(timeIntervalSince1970: 551 * 86400)
    XCTAssertFalse(SchoolYearBounds.valid(start, justOver))
}
}
