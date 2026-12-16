import XCTest
@testable import EmberGuideCore
final class SparkRestartMessageTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkRestartMessage.recover(turn:["status":"pending","id":"x"]),["status":"interrupted","id":"x","error":"Spark restarted before this answer finished. Ask your question again."])
        XCTAssertEqual(SparkRestartMessage.recover(turn:["status":"failed","error":"E"]),["status":"failed","error":"E"])
    }
    func testEdgeCase() {
    let recovered = SparkRestartMessage.recover(turn: ["status": "pending"])
    XCTAssertEqual(recovered["status"], "interrupted")
    XCTAssertEqual(recovered["error"], "Spark restarted before this answer finished. Ask your question again.")
    XCTAssertEqual(SparkRestartMessage.recover(turn: [:]), [:])
    XCTAssertEqual(SparkRestartMessage.recover(turn: ["status": "done", "error": "E"])["status"], "done")
}
}
