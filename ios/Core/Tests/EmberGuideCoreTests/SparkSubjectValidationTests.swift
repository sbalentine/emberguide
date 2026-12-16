import XCTest
@testable import EmberGuideCore
final class SparkSubjectValidationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSubjectValidation.title(raw:"  Science Lab  "),"Science Lab")
        XCTAssertNil(SparkSubjectValidation.title(raw:"Study\n"))
        XCTAssertNil(SparkSubjectValidation.title(raw:String(repeating:"a",count:81)))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkSubjectValidation.title(raw: "  Hi  "), "Hi")
    XCTAssertNil(SparkSubjectValidation.title(raw: "   "))
}
}
