import XCTest
@testable import EmberGuideCore

final class PlannerDueTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerDue.date(nil,nil,nil,"1970-01-01T00:00:00Z"),Date(timeIntervalSince1970:0))
        XCTAssertNil(PlannerDue.date("bad","1970-01-01T00:00:00Z",nil,nil))
        XCTAssertEqual(PlannerDue.date(nil,"1970-01-01T01:00:00.000+01:00",nil,nil),Date(timeIntervalSince1970:0))
    }

    func testEdgeCase() {
        XCTAssertNil(PlannerDue.date("", nil, nil, "1970-01-01T00:00:00Z"))
    }
}
