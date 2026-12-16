import XCTest
@testable import EmberGuideCore
final class ParityCanvasOriginTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(CanvasOrigin.normalize("")) }
    func testBoundary1() { XCTAssertEqual(CanvasOrigin.normalize("https://School.Example.TEST:443"), "https://school.example.test") }
}
