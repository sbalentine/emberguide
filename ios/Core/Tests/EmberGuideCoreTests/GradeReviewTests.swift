import XCTest
@testable import EmberGuideCore
final class GradeReviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeReview.label(69.99,100),"<70%")
        XCTAssertEqual(GradeReview.label(70,100),"70.0%")
        XCTAssertNil(GradeReview.label(70,0))
    }
    func testEdgeCase() {
    XCTAssertEqual(GradeReview.label(69.94, 100), "69.9%")
    XCTAssertEqual(GradeReview.label(35, 50), "70.0%")
    XCTAssertNil(GradeReview.label(50, -1))
}
}
