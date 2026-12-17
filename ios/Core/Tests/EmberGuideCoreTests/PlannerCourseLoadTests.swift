import XCTest
@testable import EmberGuideCore
final class PlannerCourseLoadTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerCourseLoad.counts(rows:[(1,3,2),(1,3,2),(2,3,nil)],day:2),[1:1])
        XCTAssertEqual(PlannerCourseLoad.counts(rows:[],day:1),[:])
    }
    func testEdgeCase() {
        let rows = [(1, 3, 2), (1, 3, 2), (2, 3, nil)]
        let result = PlannerCourseLoad.counts(rows: rows, day: 2)
        XCTAssertEqual(result[1], 1)
        XCTAssertNil(result[2])
        let otherDay = PlannerCourseLoad.counts(rows: rows, day: 3)
        XCTAssertTrue(otherDay.isEmpty)
    }
}
