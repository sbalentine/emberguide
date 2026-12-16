import XCTest
@testable import EmberGuideCore
final class SparkHistoryIdentifierTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkHistoryIdentifier.valid(id:"01234567-aaaa-bbbb-cccc-111111111111"),true)
        XCTAssertEqual(SparkHistoryIdentifier.valid(id:"01234567-AAAA-bbbb-cccc-111111111111"),false)
        XCTAssertEqual(SparkHistoryIdentifier.valid(id:"abc"),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkHistoryIdentifier.valid(id: "00000000-0000-0000-0000-000000000000"), true)
    XCTAssertEqual(SparkHistoryIdentifier.valid(id: "01234567-aaaa-bbbb-cccc-11111111111"), false)
    XCTAssertEqual(SparkHistoryIdentifier.valid(id: "01234567-aaaa-bbbb-cccc-111111111111-"), false)
    XCTAssertEqual(SparkHistoryIdentifier.valid(id: "01234567-aaaa-bbbb-cccc-11111111111g"), false)
}
}
