import XCTest
@testable import EmberGuideCore
final class SparkQuestionValidationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkQuestionValidation.clean(question:"  Lab? ",limit:4),"Lab?")
        XCTAssertNil(SparkQuestionValidation.clean(question:" ",limit:3))
        XCTAssertNil(SparkQuestionValidation.clean(question:"abc",limit:2))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkQuestionValidation.clean(question: "  hi  ", limit: 2), "hi")
    XCTAssertNil(SparkQuestionValidation.clean(question: "hello", limit: 0))
}
}
