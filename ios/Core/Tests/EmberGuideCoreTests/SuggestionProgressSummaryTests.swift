import XCTest
@testable import EmberGuideCore
final class SuggestionProgressSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionProgressSummary.counts(batches:[[1,2],[2,3]],applied:[1,4]),[3,1,2])
        XCTAssertEqual(SuggestionProgressSummary.counts(batches:[],applied:[]),[0,0,0])
    }
    func testEdgeCase() {
    XCTAssertEqual(SuggestionProgressSummary.counts(batches: [[7, 7, 8], [8, 9]], applied: [7, 7, 9, 3]), [3, 2, 1])
    XCTAssertEqual(SuggestionProgressSummary.counts(batches: [[1, 2, 3], [3, 4]], applied: [5, 6]), [4, 0, 4])
}
}
