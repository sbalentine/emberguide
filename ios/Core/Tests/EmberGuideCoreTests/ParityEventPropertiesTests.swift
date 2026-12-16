import XCTest
@testable import EmberGuideCore
final class ParityEventPropertiesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(EventProperties.parse(["DTSTART;VALUE=DATE-TIME;TZID=America/New_York:20261214T090000"]), ["DTSTART":"20261214T090000"]) }
    func testBoundary1() { XCTAssertEqual(EventProperties.parse(["SUMMARY:", "PRIORITY:1", "SUMMARY:Later"]), ["SUMMARY":""]) }
}
