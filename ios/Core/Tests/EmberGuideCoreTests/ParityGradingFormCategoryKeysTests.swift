import XCTest
@testable import EmberGuideCore
final class ParityGradingFormCategoryKeysTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingFormCategoryKeys.ids(keys:["grading_category_7_name","grading_category_7-2_name","grading_category_7_name"]), ["7","7-2","7"]) }
    func testBoundary1() { XCTAssertEqual(GradingFormCategoryKeys.ids(keys:["grading_category_10_weight","grading_category_10_name"]), ["10"]) }
}
