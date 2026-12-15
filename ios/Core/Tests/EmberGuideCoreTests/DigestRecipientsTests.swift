import XCTest
@testable import EmberGuideCore
final class DigestRecipientsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestRecipients.normalized(" A@example.test; b@example.test,A@example.test "),["a@example.test","b@example.test"])
        XCTAssertEqual(DigestRecipients.normalized(" , ; "),[])
    }
    func testEdgeCase() {
    let mixed = "  Alice@Example.TEST,,bob@example.test;alice@example.test "
    XCTAssertEqual(DigestRecipients.normalized(mixed), ["alice@example.test", "bob@example.test"])
    XCTAssertEqual(DigestRecipients.normalized(";;;   ,, "), [])
    XCTAssertEqual(DigestRecipients.normalized(""), [])
}
}
