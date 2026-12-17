import XCTest
@testable import EmberGuideCore
final class ParityGradeReviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeReview.label(69.96, 100), "<70%") }
    func testBoundary1() { XCTAssertNil(GradeReview.label(0, 0)) }
}
