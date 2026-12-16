import XCTest
@testable import EmberGuideCore
final class ParityRecipientListFailureTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(RecipientListFailure.error(rows:[("first@example.com", true), ("second@example.com", true)], label: "alerts", required: true)) }
    func testBoundary1() { XCTAssertEqual(RecipientListFailure.error(rows:[("bad@example.com", false), ("good@example.com", true)], label: "digest", required: false), "Invalid email address: bad@example.com") }
}
