import XCTest
@testable import EmberGuideCore
final class PlannerCommentSnippetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerCommentSnippet.preview(text:"  Hello   world ",limit:7),"Hello w")
        XCTAssertNil(PlannerCommentSnippet.preview(text:" ",limit:4))
    }
    func testEdgeCase() {
        XCTAssertEqual(PlannerCommentSnippet.preview(text: "a\tb   c", limit: 3), "a b")
        XCTAssertNil(PlannerCommentSnippet.preview(text: "text", limit: 0))
    }
}
