import XCTest
@testable import EmberGuideCore
final class SparkSourceDeduplicationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSourceDeduplication.unique(rows:[["url":"a","title":"1"],["url":"a"],["url":"b"]],limit:2),[["url":"a","title":"1"],["url":"b"]])
        XCTAssertEqual(SparkSourceDeduplication.unique(rows:[["url":"x"]],limit:0),[])
    }
    func testEdgeCase() {
    let rows = [["url": "a", "title": "first"], ["url": "a", "title": "second"], ["url": "b", "title": "third"]]
    let result = SparkSourceDeduplication.unique(rows: rows, limit: 2)
    XCTAssertEqual(result.count, 2)
    XCTAssertEqual(result[0]["title"], "first")
    XCTAssertEqual(result[1]["title"], "third")
    XCTAssertEqual(SparkSourceDeduplication.unique(rows: rows, limit: -1), [])
}
}
