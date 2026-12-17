import XCTest
@testable import EmberGuideCore
final class ParityGradeAssignmentCategoryErrorsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeAssignmentCategoryErrors.invalid(keys:["custom-b":"y","canvas-2":"x","other":"x"], categories:["x"]), ["custom-b","other"]) }
    func testBoundary1() { XCTAssertEqual(GradeAssignmentCategoryErrors.invalid(keys:[:], categories:["x"]), []) }
}
