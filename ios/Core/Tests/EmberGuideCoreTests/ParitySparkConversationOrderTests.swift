import XCTest
@testable import EmberGuideCore
final class ParitySparkConversationOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkConversationOrder.indices(updated:[5,5,1,5]), [3,1,0,2]) }
    func testBoundary1() { XCTAssertEqual(SparkConversationOrder.indices(updated:[10,1,10,1]), [2,0,3,1]) }
}
