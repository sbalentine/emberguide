import XCTest
@testable import EmberGuideCore
final class ParityRecipientValidationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(RecipientValidation.error(["a@b"], label: "digest", required: false), "Invalid email address: a@b") }
    func testBoundary1() { XCTAssertNil(RecipientValidation.error(["teacher+digest@school.test"], label: "backup recipient", required: true)) }
}
