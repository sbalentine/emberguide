import XCTest
@testable import EmberGuideCore
final class ParitySparkAssessmentKeyTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssessmentKey.key(text:"Science 42 Lab"), "science 42 lab") }
    func testBoundary1() { XCTAssertEqual(SparkAssessmentKey.key(text:"  --  Unit 12 (Review)  "), "unit 12 review") }
}
