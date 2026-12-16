import XCTest
@testable import EmberGuideCore
final class ParityIcsDateTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(IcsDate.day("20241231T235959", zone: TimeZone(secondsFromGMT: 0)!), "2024-12-31") }
    func testBoundary1() { XCTAssertNil(IcsDate.day("", zone: TimeZone(secondsFromGMT: 0)!)) }
}
