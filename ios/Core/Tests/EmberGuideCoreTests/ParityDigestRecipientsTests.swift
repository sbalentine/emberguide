import XCTest
@testable import EmberGuideCore
final class ParityDigestRecipientsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestRecipients.normalized("c@example.test,b@example.test,c@example.test,a@example.test"), ["c@example.test","b@example.test","a@example.test"]) }
    func testBoundary1() { XCTAssertEqual(DigestRecipients.normalized("Zed@Example.org;"), ["zed@example.org"]) }
}
