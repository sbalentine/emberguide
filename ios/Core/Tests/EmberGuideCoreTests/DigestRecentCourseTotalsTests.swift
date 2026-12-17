import XCTest
@testable import EmberGuideCore
final class DigestRecentCourseTotalsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestRecentCourseTotals.counts(rows:[(1,0),(1,604800),(2,604801),(3,nil)],now:604800),[1:2])
        XCTAssertEqual(DigestRecentCourseTotals.counts(rows:[],now:1),[:])
    }
    func testEdgeCase() {
        let result = DigestRecentCourseTotals.counts(rows: [(7, 604801), (8, 604800), (9, nil)], now: 604800)
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result[8], 1)
        XCTAssertNil(result[7])
        XCTAssertNil(result[9])
    }
}
