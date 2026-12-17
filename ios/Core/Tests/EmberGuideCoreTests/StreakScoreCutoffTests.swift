import XCTest
@testable import EmberGuideCore
final class StreakScoreCutoffTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StreakScoreCutoff.firstFailure(percentages:[90,80,79.9,100],threshold:80),2)
        XCTAssertNil(StreakScoreCutoff.firstFailure(percentages:[90,90],threshold:90))
    }
    func testEdgeCase() {
    XCTAssertEqual(StreakScoreCutoff.firstFailure(percentages: [79.9, 90], threshold: 80), 0)
    XCTAssertNil(StreakScoreCutoff.firstFailure(percentages: [], threshold: 80))
}
}
