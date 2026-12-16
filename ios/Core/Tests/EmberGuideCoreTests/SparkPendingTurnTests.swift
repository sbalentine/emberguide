import XCTest
@testable import EmberGuideCore
final class SparkPendingTurnTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkPendingTurn.fields(id:"a",question:"Why?",stamp:"t"),["id":"a","question":"Why?","answer":"","status":"pending","created_at":"t","updated_at":"t"])
        XCTAssertEqual(SparkPendingTurn.fields(id:"b",question:"Q",stamp:"u"),["id":"b","question":"Q","answer":"","status":"pending","created_at":"u","updated_at":"u"])
    }
    func testEdgeCase() {
    let blank = SparkPendingTurn.fields(id: "", question: "", stamp: "")
    XCTAssertEqual(blank.count, 6)
    XCTAssertEqual(blank["status"], "pending")
    XCTAssertEqual(blank["answer"], "")
    XCTAssertNil(blank["error"])
    XCTAssertNil(blank["search"])
    XCTAssertNil(blank["web_search"])
}
}
