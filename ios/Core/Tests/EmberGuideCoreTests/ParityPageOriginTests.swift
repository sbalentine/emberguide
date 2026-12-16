import XCTest
@testable import EmberGuideCore
final class ParityPageOriginTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(PageOrigin.path("",base:"https://a.test")) }
    func testBoundary1() { XCTAssertEqual(PageOrigin.path("https://a.test",base:"https://a.test"), "/") }
}
