import XCTest
@testable import EmberGuideCore
final class PlannerCommentByCourseTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerCommentByCourse.counts(rows:[(1,3,true),(1,3,true),(2,3,false)]),[1:1])
        XCTAssertEqual(PlannerCommentByCourse.counts(rows:[]),[:])
    }
    func testEdgeCase() {
        let rows: [(Int, Int, Bool)] = [(7, 1, false), (7, 2, true), (7, 2, true)]
        XCTAssertEqual(PlannerCommentByCourse.counts(rows: rows), [7: 1])
    }
}
