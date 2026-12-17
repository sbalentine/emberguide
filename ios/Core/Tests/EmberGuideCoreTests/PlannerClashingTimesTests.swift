import XCTest
@testable import EmberGuideCore
final class PlannerClashingTimesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerClashingTimes.slots(times:[4,3,4,nil,nil,3]),[3,4])
        XCTAssertEqual(PlannerClashingTimes.slots(times:[1]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(PlannerClashingTimes.slots(times: [4, 3, 4, nil, nil, 3]), [3, 4])
    XCTAssertEqual(PlannerClashingTimes.slots(times: [1]), [])
    XCTAssertEqual(PlannerClashingTimes.slots(times: [7, 7, 7, 7, 9, 9, nil, 2]), [7, 9])
    XCTAssertEqual(PlannerClashingTimes.slots(times: [nil, 0, 0, 0]), [0])
}
}
