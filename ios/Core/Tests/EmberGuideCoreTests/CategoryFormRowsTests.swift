import XCTest
@testable import EmberGuideCore

final class CategoryFormRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryFormRows.parse(["grading_category_a_name":" Quiz ","grading_category_a_weight":" 30 "]),["a":["Quiz","30"]])
        XCTAssertNil(CategoryFormRows.parse(["grading_category_a_name":"Test"]))
        XCTAssertEqual(CategoryFormRows.parse(["grading_category_b_name":" "]),[:])
    }
    func testEdgeCase() {
        XCTAssertNil(CategoryFormRows.parse(["grading_category_q-name_name":"A","grading_category_q-name_weight":"1e400"]))
        XCTAssertEqual(CategoryFormRows.parse(["grading_category_bad_id_name":"A"]), [:])
        XCTAssertNil(CategoryFormRows.parse(["grading_category_x_name":"A","grading_category_x_weight":"nan"]))
    }
}
