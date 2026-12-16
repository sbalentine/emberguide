import XCTest
@testable import EmberGuideCore
final class WeightedCourseFailureTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedCourseFailure.message(rows:[(0,80),(25,0)]),"No graded work in a positive-weight category yet.")
        XCTAssertNil(WeightedCourseFailure.message(rows:[(10,10)]))
    }
    func testEdgeCase() {
        XCTAssertEqual(
            WeightedCourseFailure.message(rows: []),
            "No graded work in a positive-weight category yet."
        )
    }
}
