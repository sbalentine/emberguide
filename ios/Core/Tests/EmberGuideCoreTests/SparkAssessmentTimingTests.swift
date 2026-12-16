import XCTest
@testable import EmberGuideCore

final class SparkAssessmentTimingTests: XCTestCase {
    func testContract() {
        XCTAssertNil(SparkAssessmentTiming.label(day:1,today:2,includePast:false,formatted:"X"))
        XCTAssertEqual(SparkAssessmentTiming.label(day:1,today:2,includePast:true,formatted:"X"),"past")
        XCTAssertEqual(SparkAssessmentTiming.label(day:3,today:2,includePast:false,formatted:"X"),"tomorrow")
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkAssessmentTiming.label(day:Int.max,today:Int.max,includePast:false,formatted:"X"),"today")
        XCTAssertEqual(SparkAssessmentTiming.label(day:9,today:1,includePast:true,formatted:"Fri"),"Fri")
    }
}
