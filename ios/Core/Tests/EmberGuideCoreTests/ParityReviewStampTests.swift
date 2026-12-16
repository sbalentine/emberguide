import XCTest
@testable import EmberGuideCore
final class ParityReviewStampTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewStamp.retained(7, 10, "", score: 7, possible: 10), "") }
    func testBoundary1() { XCTAssertNil(ReviewStamp.retained(7, 10, nil, score: 7, possible: 10)) }
}
