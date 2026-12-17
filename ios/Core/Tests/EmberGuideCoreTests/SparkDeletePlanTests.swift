import XCTest
@testable import EmberGuideCore
final class SparkDeletePlanTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkDeletePlan.remaining(ids:["a","b"],target:"a",statuses:["failed"]),["b"])
        XCTAssertNil(SparkDeletePlan.remaining(ids:["x"],target:"x",statuses:["pending"]))
        XCTAssertNil(SparkDeletePlan.remaining(ids:[],target:"y",statuses:[]))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkDeletePlan.remaining(ids: ["a", "b", "a"], target: "a", statuses: ["done"]), ["b"])
    XCTAssertNil(SparkDeletePlan.remaining(ids: ["a", "b"], target: "c", statuses: []))
}
}
