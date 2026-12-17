import XCTest
@testable import EmberGuideCore
final class GradingFormCategoryKeysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradingFormCategoryKeys.ids(keys:["grading_category_A-1_name","grading_category_A-1_weight","grading_category_é_name"]),["A-1"])
        XCTAssertEqual(GradingFormCategoryKeys.ids(keys:["grading_category__name"]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(GradingFormCategoryKeys.ids(keys: ["grading_category_b_name", "grading_category_a_name"]), ["b", "a"])
    XCTAssertEqual(GradingFormCategoryKeys.ids(keys: ["grading_category_a_b_name"]), [])
}
}
