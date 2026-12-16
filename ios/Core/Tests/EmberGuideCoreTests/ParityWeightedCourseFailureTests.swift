import XCTest
@testable import EmberGuideCore
final class ParityWeightedCourseFailureTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedCourseFailure.message(rows: [(-1, 10)]), "No graded work in a positive-weight category yet.") }
    func testBoundary1() { XCTAssertNil(WeightedCourseFailure.message(rows: [(0, 50), (20, 5)])) }
}
