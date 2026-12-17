import XCTest
@testable import EmberGuideCore
final class ParityLinkedPageFetchPlanTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LinkedPageFetchPlan.paths(links:["p", "q", "p", "r"], age:["q": 3600], prefetched:["r"]), ["p", "q"]) }
    func testBoundary1() { XCTAssertEqual(LinkedPageFetchPlan.paths(links:["m", "n", "o"], age:["m": 3599, "n": 3601], prefetched:[]), ["n", "o"]) }
}
