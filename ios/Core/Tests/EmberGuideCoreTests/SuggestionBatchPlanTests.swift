import XCTest
@testable import EmberGuideCore
final class SuggestionBatchPlanTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionBatchPlan.batches(ids:["a","b","c"],size:2),[["a","b"],["c"]])
        XCTAssertEqual(SuggestionBatchPlan.batches(ids:["x"],size:0),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SuggestionBatchPlan.batches(ids: ["a", "b", "c", "d", "e"], size: 3), [["a", "b", "c"], ["d", "e"]])
    XCTAssertEqual(SuggestionBatchPlan.batches(ids: ["a", "b", "c"], size: 20), [["a", "b", "c"]])
    XCTAssertEqual(SuggestionBatchPlan.batches(ids: ["a", "b", "c"], size: -3), [])
}
}
