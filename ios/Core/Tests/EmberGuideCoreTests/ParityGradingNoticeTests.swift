import XCTest
@testable import EmberGuideCore
final class ParityGradingNoticeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingNotice.message(3), "Provisional grade: 3 uncategorized graded assignments excluded. Assign categories to update.") }
    func testBoundary1() { XCTAssertEqual(GradingNotice.message(7), "Provisional grade: 7 uncategorized graded assignments excluded. Assign categories to update.") }
}
