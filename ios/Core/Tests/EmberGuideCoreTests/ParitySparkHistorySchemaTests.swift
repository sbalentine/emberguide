import XCTest
@testable import EmberGuideCore
final class ParitySparkHistorySchemaTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkHistorySchema.valid(version:0, conversationMap:true, hasContexts:false), false) }
    func testBoundary1() { XCTAssertEqual(SparkHistorySchema.valid(version:2, conversationMap:false, hasContexts:true), false) }
}
