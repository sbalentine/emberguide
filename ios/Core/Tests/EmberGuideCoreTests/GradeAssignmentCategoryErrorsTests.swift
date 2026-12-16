import XCTest
@testable import EmberGuideCore
final class GradeAssignmentCategoryErrorsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeAssignmentCategoryErrors.invalid(keys:["custom-a":"x","canvas-":"x","bad":"x"],categories:["x"]),["bad","canvas-"])
        XCTAssertEqual(GradeAssignmentCategoryErrors.invalid(keys:["canvas-1":"unknown"],categories:[]),["canvas-1"])
    }
    func testEdgeCase() {
    let result = GradeAssignmentCategoryErrors.invalid(keys: ["custom-": "x", "canvas-1": "x"], categories: ["x"])
    XCTAssertEqual(result, ["custom-"])
}
}
