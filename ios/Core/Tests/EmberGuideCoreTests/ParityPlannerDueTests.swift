import XCTest
@testable import EmberGuideCore
final class ParityPlannerDueTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PlannerDue.date(nil, "2020-03-01T10:30:45.250+00:00", nil, nil), Date(timeIntervalSince1970:1583058645.25)) }
    func testBoundary1() { XCTAssertNil(PlannerDue.date("1970-01-01", nil, "1970-01-02T00:00:00Z", nil)) }
}
