import XCTest
@testable import EmberGuideCore
final class SchoolYearValidationTests: XCTestCase {
    func testContract() {
        XCTAssertNil(SchoolYearValidation.error(start:10,end:560))
        XCTAssertEqual(SchoolYearValidation.error(start:5,end:4),"The last day of school must be after the first day.")
        XCTAssertEqual(SchoolYearValidation.error(start:nil,end:1),"Enter valid first and last school dates.")
        XCTAssertEqual(SchoolYearValidation.error(start:2,end:553),"The school year must be 550 days or fewer.")
    }
    func testEdgeCase() {
    XCTAssertEqual(SchoolYearValidation.error(start: 0, end: 550), nil)
}
}
