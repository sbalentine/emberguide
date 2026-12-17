import XCTest
@testable import EmberGuideCore
final class ParityReviewRequiredFieldsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewRequiredFields.valid(fields:["course_id":"c1","assignment_id":"a1","name":"   ","course_name":"Math 101"]), true) }
    func testBoundary1() { XCTAssertEqual(ReviewRequiredFields.valid(fields:["course_id":"c1","assignment_id":"a1","name":"Lab"]), false) }
}
