import XCTest
@testable import EmberGuideCore
final class ParitySparkTurnCountsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkTurnCounts.counts(states:["pending","completed","pending"]), [1,2,0]) }
    func testBoundary1() { XCTAssertEqual(SparkTurnCounts.counts(states:["interrupted","interrupted","completed"]), [1,0,2]) }
}
