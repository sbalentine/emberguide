import XCTest
@testable import EmberGuideCore
final class SparkTurnsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkTurns.messages([("pending","Q","")]),[["role":"user","content":"Q"]])
        XCTAssertEqual(SparkTurns.messages([("completed","A","B"),("interrupted","C","D")]),[["role":"user","content":"A"],["role":"assistant","content":"B"]])
    }
    func testEdgeCase() {
    let turns: [(status: String, question: String, answer: String)] = [
        ("failed", "Q", "A"),
        ("pending", "Hello", "")
    ]
    let result = SparkTurns.messages(turns)
    XCTAssertEqual(result, [["role": "user", "content": "Hello"]])
}
}
