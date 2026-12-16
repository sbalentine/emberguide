import XCTest
@testable import EmberGuideCore
final class ParityDigestOverviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestOverview.valid(["a", "bb", "ccc", "dddd"]), true) }
    func testBoundary1() { XCTAssertEqual(DigestOverview.valid(["a", "bb", "ccc", "dddd", "eeeee"]), false) }
}
