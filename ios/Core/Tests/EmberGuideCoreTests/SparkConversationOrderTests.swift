import XCTest
@testable import EmberGuideCore
final class SparkConversationOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkConversationOrder.indices(updated:[3,1,3,4]),[3,2,0,1])
        XCTAssertEqual(SparkConversationOrder.indices(updated:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkConversationOrder.indices(updated: [2, 2, 2]), [2, 1, 0])
}
}
