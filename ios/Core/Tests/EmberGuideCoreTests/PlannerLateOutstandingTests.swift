import XCTest
@testable import EmberGuideCore
final class PlannerLateOutstandingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerLateOutstanding.ids(rows:[(1,2,"missing-status"),(2,1,"graded"),(3,3,"not-submitted")],now:3),[1])
        XCTAssertEqual(PlannerLateOutstanding.ids(rows:[],now:0),[])
    }
    func testEdgeCase() {
        let rows: [(Int, Int?, String)] = [(7, nil, "not-submitted"), (8, 0, "missing-status")]
        XCTAssertEqual(PlannerLateOutstanding.ids(rows: rows, now: 1), [8])
    }
}
