import XCTest
@testable import EmberGuideCore
final class SuggestionReviewBucketsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionReviewBuckets.buckets(ids:[4,3,2],choices:[4:"x",2:"x"]),["x":[4,2]])
        XCTAssertEqual(SuggestionReviewBuckets.buckets(ids:[],choices:[:]),[:])
    }
    func testEdgeCase() {
        let empty = SuggestionReviewBuckets.buckets(ids: [7], choices: [:])
        XCTAssertTrue(empty.isEmpty)
        let grouped = SuggestionReviewBuckets.buckets(ids: [1, 2, 1], choices: [1: "a", 2: "b"])
        XCTAssertEqual(grouped["a"], [1, 1])
        XCTAssertEqual(grouped["b"], [2])
        XCTAssertEqual(grouped.count, 2)
    }
}
