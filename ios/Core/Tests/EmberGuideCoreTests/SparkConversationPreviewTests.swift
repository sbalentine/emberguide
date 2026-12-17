import XCTest
@testable import EmberGuideCore
final class SparkConversationPreviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkConversationPreview.snippet(rows:[("completed","Q","Answer"),("failed","oops","")],limit:3),"Ans")
        XCTAssertEqual(SparkConversationPreview.snippet(rows:[("pending","Ask","")],limit:8),"Ask")
        XCTAssertNil(SparkConversationPreview.snippet(rows:[],limit:3))
    }
    func testEdgeCase() {
    let rows: [(String, String, String)] = [
        ("completed", "Q", "First"),
        ("failed", "Q", "Second"),
        ("completed", "Q", "Third")
    ]
    XCTAssertEqual(SparkConversationPreview.snippet(rows: rows, limit: 2), "Th")
}
}
