import XCTest
@testable import EmberGuideCore
final class StrongScoreRecoveryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StrongScoreRecovery.remaining(newest:[90,95,70,100],threshold:90,goal:5),3)
        XCTAssertEqual(StrongScoreRecovery.remaining(newest:[100],threshold:85,goal:1),0)
    }
    func testEdgeCase() {
    XCTAssertEqual(StrongScoreRecovery.remaining(newest: [], threshold: 90, goal: 3), 3)
    XCTAssertEqual(StrongScoreRecovery.remaining(newest: [80, 95, 99], threshold: 90, goal: 2), 2)
    XCTAssertEqual(StrongScoreRecovery.remaining(newest: [95, 99, 100], threshold: 90, goal: 2), 0)
}
}
