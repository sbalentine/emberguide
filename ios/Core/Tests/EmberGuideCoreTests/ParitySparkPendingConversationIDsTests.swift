import XCTest
@testable import EmberGuideCore
final class ParitySparkPendingConversationIDsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkPendingConversationIDs.busy(states:["m":["pending"],"a":["pending","completed"],"b":[]]), ["a","m"]) }
    func testBoundary1() { XCTAssertEqual(SparkPendingConversationIDs.busy(states:["c":[],"d":["failed","completed"]]), []) }
}
