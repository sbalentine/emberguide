import XCTest
@testable import EmberGuideCore
final class RecipientValidationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(RecipientValidation.error([],label:"backup recipient",required:true),"Enter at least one backup recipient email address")
        XCTAssertEqual(RecipientValidation.error(["a@b.test","bad","x"],label:"digest",required:false),"Invalid email address: bad")
        XCTAssertNil(RecipientValidation.error(["a@b.test"],label:"digest",required:true))
    }
    func testEdgeCase() {
    XCTAssertEqual(
        RecipientValidation.error(["a@b.test", "a@.test"], label: "digest", required: false),
        "Invalid email address: a@.test"
    )
    XCTAssertNil(RecipientValidation.error([], label: "digest", required: false))
}

    func testEmbeddedLineBreakAndExtraSeparator() {
        for address in ["a\r\nb@school.test", "a@\u{301}b@school.test", "x@y."] {
            XCTAssertEqual(RecipientValidation.error([address], label:"digest", required:false), "Invalid email address: " + address)
        }
    }
}
