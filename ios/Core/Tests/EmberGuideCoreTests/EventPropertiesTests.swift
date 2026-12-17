import XCTest
@testable import EmberGuideCore
final class EventPropertiesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(EventProperties.parse(["DTSTART;VALUE=DATE:20261214","SUMMARY:A:B","SUMMARY:C","X:Z"]),["DTSTART":"20261214","SUMMARY":"A:B"])
        XCTAssertEqual(EventProperties.parse(["malformed"]),[:])
    }
    func testEdgeCase() {
    let result = EventProperties.parse(["DESCRIPTION:First", "DESCRIPTION:Second", "LOCATION:", "IGNORED"])
    XCTAssertEqual(result["DESCRIPTION"], "First")
    XCTAssertEqual(result["LOCATION"], "")
    XCTAssertNil(result["IGNORED"])
}
}
