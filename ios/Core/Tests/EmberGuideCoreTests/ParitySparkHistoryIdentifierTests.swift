import XCTest
@testable import EmberGuideCore
final class ParitySparkHistoryIdentifierTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkHistoryIdentifier.valid(id:""), false) }
    func testBoundary1() { XCTAssertEqual(SparkHistoryIdentifier.valid(id:"ffffffff-ffff-ffff-ffff-ffffffffffff"), true) }
}
