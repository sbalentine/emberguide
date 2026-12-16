import XCTest
@testable import EmberGuideCore
final class ParitySparkLegacyTurnFieldsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkLegacyTurnFields.valid(keys:["status","context_id","question"]), false) }
    func testBoundary1() { XCTAssertEqual(SparkLegacyTurnFields.valid(keys:["context_data_updated"]), true) }
}
