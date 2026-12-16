import XCTest
@testable import EmberGuideCore
final class ReviewNumericValidityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewNumericValidity.valid(score:11,possible:10),true)
        XCTAssertEqual(ReviewNumericValidity.valid(score:0,possible:0),false)
        XCTAssertEqual(ReviewNumericValidity.valid(score:Double.nan,possible:2),false)
    }
    func testEdgeCase() {
        XCTAssertTrue(ReviewNumericValidity.valid(score: -2.5, possible: 5))
        XCTAssertFalse(ReviewNumericValidity.valid(score: 3, possible: .infinity))
    }
}
