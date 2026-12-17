import XCTest
@testable import EmberGuideCore
final class PlannerStatusBucketsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerStatusBuckets.group(rows:[(1,"not-submitted"),(2,"graded"),(3,"late-status")]),["pending":[1],"complete":[2,3]])
        XCTAssertEqual(PlannerStatusBuckets.group(rows:[]),[:])
    }
    func testEdgeCase() {
    let grouped = PlannerStatusBuckets.group(rows: [(4, "missing-status"), (9, "submitted"), (11, "not-submitted")])
    XCTAssertEqual(grouped.count, 3)
    XCTAssertEqual(grouped["missing"], [4])
    XCTAssertEqual(grouped["complete"], [9])
    XCTAssertEqual(grouped["pending"], [11])
}
}
