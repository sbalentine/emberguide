import XCTest
@testable import EmberGuideCore
final class ParityWelcomeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(Welcome.greeting(13, "Beth", nil), "Good afternoon, Beth!") }
    func testBoundary1() { XCTAssertEqual(Welcome.greeting(6, "Cal", "Calvin Klein"), "Good morning, Cal!") }
}
