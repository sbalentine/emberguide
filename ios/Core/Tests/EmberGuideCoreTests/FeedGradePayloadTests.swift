import XCTest
@testable import EmberGuideCore
final class FeedGradePayloadTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedGradePayload.payload(previous:nil,score:0,possible:20),["score":0,"points_possible":20])
        XCTAssertEqual(FeedGradePayload.payload(previous:2,score:3,possible:nil),["score":3,"previous_score":2])
        XCTAssertNil(FeedGradePayload.payload(previous:2,score:2,possible:10))
    }
    func testEdgeCase() {
        let result = FeedGradePayload.payload(previous: 0, score: 4.5, possible: 0)
        XCTAssertEqual(result?["previous_score"], 0)
        XCTAssertEqual(result?["points_possible"], 0)
        XCTAssertEqual(result?["score"], 4.5)
    }
}
