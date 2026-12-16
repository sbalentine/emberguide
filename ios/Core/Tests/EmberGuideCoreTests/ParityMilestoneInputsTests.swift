import XCTest
@testable import EmberGuideCore
final class ParityMilestoneInputsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(MilestoneInputs.values(streaks:["school_year":7.0, "graded_assignments":1.0],graded:5,completed:3,total:8), ["graded_assignments":5.0, "school_year":37.5]) }
    func testBoundary1() { XCTAssertEqual(MilestoneInputs.values(streaks:["b":2.0],graded:7,completed:0,total:0), ["b":2.0, "graded_assignments":7.0, "school_year":0.0]) }
}
