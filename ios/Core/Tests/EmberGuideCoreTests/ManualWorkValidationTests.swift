import XCTest
@testable import EmberGuideCore
final class ManualWorkValidationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualWorkValidation.message(" ",knownClass:false,validDate:false),"Assignment name is required")
        XCTAssertEqual(ManualWorkValidation.message("test",knownClass:false,validDate:true),"Select a valid class")
        XCTAssertNil(ManualWorkValidation.message("test",knownClass:true,validDate:true))
    }
    func testEdgeCase() {
    let exactly255 = String(repeating: "a", count: 255)
    XCTAssertNil(ManualWorkValidation.message(exactly255, knownClass: true, validDate: true))
    let tooLong = String(repeating: "a", count: 256)
    XCTAssertEqual(ManualWorkValidation.message(tooLong, knownClass: true, validDate: true), "Assignment names must be 255 characters or fewer")
    XCTAssertEqual(ManualWorkValidation.message("test", knownClass: true, validDate: false), "A valid due date and time are required")
}
}
