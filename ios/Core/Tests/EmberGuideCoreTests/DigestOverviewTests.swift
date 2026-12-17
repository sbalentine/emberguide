import XCTest
@testable import EmberGuideCore
final class DigestOverviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestOverview.valid(["Study math","Read chapter 2"]),true)
        XCTAssertEqual(DigestOverview.valid(["  "]),false)
        XCTAssertEqual(DigestOverview.valid([String(repeating:"a ",count:151)]),false)
        XCTAssertEqual(DigestOverview.valid([]),false)
    }
    func testEdgeCase() {
        XCTAssertTrue(DigestOverview.valid([String(repeating:"a ",count:150)]))
        XCTAssertFalse(DigestOverview.valid([String(repeating:"a",count:601)]))
    }
}
