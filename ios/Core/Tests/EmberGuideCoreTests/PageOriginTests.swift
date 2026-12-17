import XCTest
@testable import EmberGuideCore
final class PageOriginTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PageOrigin.path("/api/v1/courses?page=2",base:"https://a.test"),"/api/v1/courses?page=2")
        XCTAssertNil(PageOrigin.path("//evil.test/api",base:"https://a.test"))
        XCTAssertNil(PageOrigin.path("https://a.test:8443/x",base:"https://a.test"))
        XCTAssertNil(PageOrigin.path("https://me@a.test/x",base:"https://a.test"))
        XCTAssertEqual(PageOrigin.path("https://a.test:443/x%20y?q=1",base:"https://a.test"),"/x%20y?q=1")
    }
    func testOriginBoundaries() {
        XCTAssertNil(PageOrigin.path("http://a.test/api",base:"https://a.test"))
        XCTAssertNil(PageOrigin.path("https://a.test//b.test/x",base:"https://a.test"))
        XCTAssertEqual(PageOrigin.path("courses?q=a%26b",base:"https://a.test"),"/courses?q=a%26b")
    }
}
