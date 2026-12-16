import XCTest
@testable import EmberGuideCore
final class ParitySparkRestartMessageTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkRestartMessage.recover(turn:["status":"pending","error":"stale"]), ["status":"interrupted","error":"Spark restarted before this answer finished. Ask your question again."]) }
    func testBoundary1() { XCTAssertEqual(SparkRestartMessage.recover(turn:["id":"x"]), ["id":"x"]) }
}
