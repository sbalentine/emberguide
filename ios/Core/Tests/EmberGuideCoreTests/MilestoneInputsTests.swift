import XCTest
@testable import EmberGuideCore
final class MilestoneInputsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(MilestoneInputs.values(streaks:["a":2],graded:8,completed:1,total:4),["a":2,"graded_assignments":8,"school_year":25])
        XCTAssertEqual(MilestoneInputs.values(streaks:[:],graded:0,completed:0,total:0),["graded_assignments":0,"school_year":0])
    }
    func testEdgeCase() {
    let result = MilestoneInputs.values(streaks: ["b": 3.5, "school_year": 99.0], graded: 2, completed: 1, total: 2)
    XCTAssertEqual(result["school_year"], 50.0)
    XCTAssertEqual(result["graded_assignments"], 2.0)
    XCTAssertEqual(result["b"], 3.5)
}
}
