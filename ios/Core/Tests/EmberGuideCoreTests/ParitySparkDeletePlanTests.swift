import XCTest
@testable import EmberGuideCore
final class ParitySparkDeletePlanTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkDeletePlan.remaining(ids:["a","b","c"], target:"b", statuses:["done","failed"]), ["a","c"]) }
    func testBoundary1() { XCTAssertNil(SparkDeletePlan.remaining(ids:[], target:"a", statuses:["done"])) }
}
