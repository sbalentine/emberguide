import XCTest
@testable import EmberGuideCore
final class ParitySchoolYearValidationTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(SchoolYearValidation.error(start:7, end:7)) }
    func testBoundary1() { XCTAssertEqual(SchoolYearValidation.error(start:3, end:nil), "Enter valid first and last school dates.") }
}
