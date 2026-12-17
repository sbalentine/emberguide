import XCTest
@testable import EmberGuideCore
final class ParitySparkTurnValidationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkTurnValidation.valid(ids:["a","b"], statuses:["pending","pending"]), true) }
    func testBoundary1() { XCTAssertEqual(SparkTurnValidation.valid(ids:["a"], statuses:["FAILED"]), false) }
}
