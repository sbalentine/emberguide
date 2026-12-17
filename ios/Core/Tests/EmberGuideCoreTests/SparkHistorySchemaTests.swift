import XCTest
@testable import EmberGuideCore
final class SparkHistorySchemaTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkHistorySchema.valid(version:2,conversationMap:true,hasContexts:false),true)
        XCTAssertEqual(SparkHistorySchema.valid(version:2,conversationMap:true,hasContexts:true),false)
        XCTAssertEqual(SparkHistorySchema.valid(version:1,conversationMap:true,hasContexts:false),false)
    }
    func testEdgeCase() {
    XCTAssertFalse(SparkHistorySchema.valid(version: 2, conversationMap: false, hasContexts: false))
    XCTAssertFalse(SparkHistorySchema.valid(version: 3, conversationMap: true, hasContexts: false))
    XCTAssertTrue(SparkHistorySchema.valid(version: 2, conversationMap: true, hasContexts: false))
}
}
