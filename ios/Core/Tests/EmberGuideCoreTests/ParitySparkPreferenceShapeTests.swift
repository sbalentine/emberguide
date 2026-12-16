import XCTest
@testable import EmberGuideCore
final class ParitySparkPreferenceShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkPreferenceShape.valid(types:["student_context":"string"]), true) }
    func testBoundary1() { XCTAssertEqual(SparkPreferenceShape.valid(types:["course_context":"string"]), false) }
}
