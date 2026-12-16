import XCTest
@testable import EmberGuideCore
final class SparkLegacyTurnFieldsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkLegacyTurnFields.valid(keys:["question","answer"]),true)
        XCTAssertEqual(SparkLegacyTurnFields.valid(keys:["context_clock"]),false)
        XCTAssertEqual(SparkLegacyTurnFields.valid(keys:["context_data_updated_at","x"]),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(SparkLegacyTurnFields.valid(keys: []))
    XCTAssertTrue(SparkLegacyTurnFields.valid(keys: ["question", "question", "answer"]))
    XCTAssertTrue(SparkLegacyTurnFields.valid(keys: ["context_ids", "context", "clock"]))
    XCTAssertFalse(SparkLegacyTurnFields.valid(keys: ["answer", "context_id"]))
}
}
