import XCTest
@testable import EmberGuideCore
final class SparkListProjectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkListProjection.fields(record:["id":"A","title":"X","answer":"secret"],count:2),["id":"A","title":"X","turn_count":"2"])
        XCTAssertEqual(SparkListProjection.fields(record:[:],count:0),["turn_count":"0"])
    }
    func testEdgeCase() {
    let projected = SparkListProjection.fields(record: ["id": "A", "title": "T", "answer": "secret"], count: 3)
    XCTAssertEqual(projected["turn_count"], "3")
    XCTAssertNil(projected["answer"])
}
}
