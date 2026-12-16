import XCTest
@testable import EmberGuideCore
final class ParityLatestFeedbackTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LatestFeedback.index([("  ", 5), ("Note", 5)]), 1) }
    func testBoundary1() { XCTAssertEqual(LatestFeedback.index([("Old", -7), ("New", nil)]), 1) }
}
