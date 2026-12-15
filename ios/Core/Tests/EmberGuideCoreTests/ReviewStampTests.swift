import XCTest
@testable import EmberGuideCore
final class ReviewStampTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewStamp.retained(7,10,"reviewed",score:7,possible:10),"reviewed")
        XCTAssertNil(ReviewStamp.retained(7,10,"reviewed",score:7,possible:11))
        XCTAssertNil(ReviewStamp.retained(7,10,"reviewed",score:6,possible:10))
    }
    func testEdgeCase() {
    XCTAssertNil(ReviewStamp.retained(nil, 10, "reviewed", score: 7, possible: 10))
    XCTAssertNil(ReviewStamp.retained(7, 11, "reviewed", score: 7, possible: 10))
    XCTAssertEqual(ReviewStamp.retained(7, 10, "reviewed", score: 7, possible: 10), "reviewed")
}
}
