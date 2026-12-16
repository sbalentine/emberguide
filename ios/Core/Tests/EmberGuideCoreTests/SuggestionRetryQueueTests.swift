import XCTest
@testable import EmberGuideCore
final class SuggestionRetryQueueTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionRetryQueue.remaining(original:["c","a","b"],saved:["a"],visible:["a","c"]),["c"])
        XCTAssertEqual(SuggestionRetryQueue.remaining(original:[],saved:[],visible:[]),[])
    }
    func testEdgeCase() {
        let result = SuggestionRetryQueue.remaining(original: ["a", "a", "b", "b"], saved: [], visible: ["a", "b", "a"])
        XCTAssertEqual(result, ["a", "b"])
    }
}
