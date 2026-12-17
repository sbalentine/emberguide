import XCTest
@testable import EmberGuideCore
final class ParitySparkQuestionValidationTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(SparkQuestionValidation.clean(question:nil, limit:5)) }
    func testBoundary1() { XCTAssertEqual(SparkQuestionValidation.clean(question:"a b", limit:3), "a b") }
}
