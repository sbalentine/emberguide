import XCTest
@testable import EmberGuideCore
final class ParityScoreThresholdTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScoreThreshold.parse("  85  "), 85) }
    func testBoundary1() { XCTAssertNil(ScoreThreshold.parse("")) }
}
