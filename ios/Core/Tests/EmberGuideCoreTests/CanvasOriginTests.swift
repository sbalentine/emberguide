import XCTest
@testable import EmberGuideCore
final class CanvasOriginTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CanvasOrigin.normalize(" https://School.example.test/// "), "https://school.example.test")
        XCTAssertNil(CanvasOrigin.normalize("https://me@school.example.test"))
        XCTAssertNil(CanvasOrigin.normalize("http://school.example.test"))
        XCTAssertNil(CanvasOrigin.normalize("https://example.test/a"))
        XCTAssertEqual(CanvasOrigin.normalize("https://school.example.test:444/"),"https://school.example.test:444")
    }
    func testOriginBoundaries() {
        XCTAssertNil(CanvasOrigin.normalize("https://a.test?x=1"))
        XCTAssertNil(CanvasOrigin.normalize("https://a.test:65536"))
        XCTAssertEqual(CanvasOrigin.normalize("https://A.test:443/"),"https://a.test")
    }
}
