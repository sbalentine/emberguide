import XCTest
@testable import EmberGuideCore
final class ParitySparkSubjectValidationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSubjectValidation.title(raw:"Curriculum planning meeting notes for the upcoming term schedule review sessions"), "Curriculum planning meeting notes for the upcoming term schedule review sessions") }
    func testBoundary1() { XCTAssertNil(SparkSubjectValidation.title(raw:nil)) }
}
