import XCTest
@testable import EmberGuideCore
final class SparkPendingConversationIDsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkPendingConversationIDs.busy(states:["x":["completed","pending"],"b":["failed"]]),["x"])
        XCTAssertEqual(SparkPendingConversationIDs.busy(states:[:]),[])
    }
    func testEdgeCase() {
        let result = SparkPendingConversationIDs.busy(states: ["z": ["pending"], "a": ["failed", "completed"]])
        XCTAssertEqual(result, ["z"])
    }
}
