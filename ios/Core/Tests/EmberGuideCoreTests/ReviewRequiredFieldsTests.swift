import XCTest
@testable import EmberGuideCore
final class ReviewRequiredFieldsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewRequiredFields.valid(fields:["course_id":"a","assignment_id":"b","name":"Lab","course_name":"X"]),true)
        XCTAssertEqual(ReviewRequiredFields.valid(fields:["name":"A"]),false)
    }
    func testEdgeCase() {
        XCTAssertFalse(ReviewRequiredFields.valid(fields: [:]))
        XCTAssertFalse(ReviewRequiredFields.valid(fields: ["course_id": "", "assignment_id": "b", "name": "Lab", "course_name": "X"]))
        XCTAssertTrue(ReviewRequiredFields.valid(fields: ["course_id": "a", "assignment_id": "b", "name": "Lab", "course_name": "X"]))
    }
}
