import XCTest
@testable import EmberGuideCore
final class SparkSourceAttributionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSourceAttribution.links(rows:[["id":"1","title":"Test","text":"skip","url":"x"]]),[["id":"1","title":"Test","url":"x"]])
        XCTAssertEqual(SparkSourceAttribution.links(rows:[["text":"skip"]]),[[:]])
    }
    func testEdgeCase() {
    let input: [[String: String]] = [["title": "T", "url": "u"], ["id": "2"]]
    XCTAssertEqual(SparkSourceAttribution.links(rows: input), [["title": "T", "url": "u"], ["id": "2"]])
}
}
