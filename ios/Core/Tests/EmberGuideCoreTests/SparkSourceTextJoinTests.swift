import XCTest
@testable import EmberGuideCore
final class SparkSourceTextJoinTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSourceTextJoin.text(entries:[["type":"text","text":"A"],["type":"image","text":"B"],["type":"text","text":"C"]]),"A\nC")
        XCTAssertEqual(SparkSourceTextJoin.text(entries:[]),"")
    }
    func testEdgeCase() {
    let entries: [[String: String]] = [
        ["type": "text", "text": "Title: A\r\nURL: http://example.test"],
        ["type": "image", "text": "ignored"],
        ["type": "text", "text": "Body"]
    ]
    let result = SparkSourceTextJoin.text(entries: entries)
    XCTAssertEqual(result, "Title: A\nURL: http://example.test\nBody")
    XCTAssertFalse(result.contains("\r"))
}
}
