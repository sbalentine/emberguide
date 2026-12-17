import XCTest
@testable import EmberGuideCore
final class GradingNoticeTests: XCTestCase {
    func testContract() {
        XCTAssertNil(GradingNotice.message(0))
        XCTAssertEqual(GradingNotice.message(1),"Provisional grade: 1 uncategorized graded assignment excluded. Assign categories to update.")
        XCTAssertEqual(GradingNotice.message(2),"Provisional grade: 2 uncategorized graded assignments excluded. Assign categories to update.")
    }
    func testEdgeCase() {
    XCTAssertNil(GradingNotice.message(-1))
    XCTAssertNil(GradingNotice.message(0))
    XCTAssertEqual(GradingNotice.message(10)?.hasSuffix("Assign categories to update."), true)
    XCTAssertEqual(GradingNotice.message(10)?.contains("10 uncategorized graded assignments"), true)
}
}
