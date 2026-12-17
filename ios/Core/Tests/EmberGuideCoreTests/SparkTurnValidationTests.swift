import XCTest
@testable import EmberGuideCore
final class SparkTurnValidationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkTurnValidation.valid(ids:["a","a"],statuses:["pending","completed"]),false)
        XCTAssertEqual(SparkTurnValidation.valid(ids:["a"],statuses:["interrupted"]),true)
        XCTAssertEqual(SparkTurnValidation.valid(ids:["x"],statuses:["unknown"]),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(SparkTurnValidation.valid(ids: [], statuses: []))
    XCTAssertFalse(SparkTurnValidation.valid(ids: ["a", "b"], statuses: ["pending"]))
}
}
