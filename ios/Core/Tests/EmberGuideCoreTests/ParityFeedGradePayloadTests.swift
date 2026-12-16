import XCTest
@testable import EmberGuideCore
final class ParityFeedGradePayloadTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(FeedGradePayload.payload(previous:3, score:nil, possible:10)) }
    func testBoundary1() { XCTAssertEqual(FeedGradePayload.payload(previous:nil, score:0, possible:nil), ["score":0]) }
}
