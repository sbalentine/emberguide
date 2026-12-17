import XCTest
@testable import EmberGuideCore
final class SparkTurnCountsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkTurnCounts.counts(states:["completed","interrupted","pending","completed"]),[2,1,1])
        XCTAssertEqual(SparkTurnCounts.counts(states:[]),[0,0,0])
    }
    func testEdgeCase() {
        let tally = SparkTurnCounts.counts(states: ["unknown", "completed", "draft", "pending"])
        XCTAssertEqual(tally, [1, 1, 0])
        XCTAssertTrue(tally.count == 3)
    }
}
