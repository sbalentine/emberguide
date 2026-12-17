import XCTest
@testable import EmberGuideCore
final class ParityStreakScoreCutoffTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(StreakScoreCutoff.firstFailure(percentages:[80.0, 80.0, 79.999], threshold:80), 2) }
    func testBoundary1() { XCTAssertNil(StreakScoreCutoff.firstFailure(percentages:[80.0], threshold:80)) }
}
