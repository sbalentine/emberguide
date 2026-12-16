import XCTest
@testable import EmberGuideCore
final class DigestRecentSectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestRecentSection.lines(rows:[]),["","GRADES POSTED IN THE LAST 7 DAYS","No grades posted."])
        XCTAssertEqual(DigestRecentSection.lines(rows:["x"]),["","GRADES POSTED IN THE LAST 7 DAYS","x"])
    }
    func testEdgeCase() {
    let result = DigestRecentSection.lines(rows: ["Math 101 - Section A: 85.0/100.0 (Jan 5)"])
    XCTAssertEqual(result.count, 3)
    XCTAssertEqual(result[1], "GRADES POSTED IN THE LAST 7 DAYS")
    XCTAssertEqual(result[2], "Math 101 - Section A: 85.0/100.0 (Jan 5)")
}
}
