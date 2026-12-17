import XCTest
@testable import EmberGuideCore
final class SparkConversationTitleTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkConversationTitle.valid(title:"  ",source:nil),false)
        XCTAssertEqual(SparkConversationTitle.valid(title:"Math",source:"manual"),true)
        XCTAssertEqual(SparkConversationTitle.valid(title:"Hi",source:"auto"),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkConversationTitle.valid(title: "  Hello  ", source: "pending"), true)
    XCTAssertEqual(SparkConversationTitle.valid(title: "x", source: "auto"), false)
    XCTAssertEqual(SparkConversationTitle.valid(title: String(repeating: "a", count: 120), source: nil), true)
    XCTAssertEqual(SparkConversationTitle.valid(title: String(repeating: "a", count: 121), source: "ai"), false)
    XCTAssertEqual(SparkConversationTitle.valid(title: "\n\t ", source: "manual"), false)
}
}
