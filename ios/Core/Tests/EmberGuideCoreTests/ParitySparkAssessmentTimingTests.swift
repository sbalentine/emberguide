import XCTest
@testable import EmberGuideCore
final class ParitySparkAssessmentTimingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssessmentTiming.label(day:5, today:5, includePast:true, formatted:"Mon"), "today") }
    func testBoundary1() { XCTAssertEqual(SparkAssessmentTiming.label(day:2, today:5, includePast:true, formatted:"Mon"), "past") }
}
