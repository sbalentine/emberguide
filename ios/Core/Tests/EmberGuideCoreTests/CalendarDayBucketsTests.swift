import XCTest
@testable import EmberGuideCore
final class CalendarDayBucketsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CalendarDayBuckets.buckets(rows:[(1,2,4),(2,4,5)],from:3,to:4),[3:[1],4:[1,2]])
        XCTAssertEqual(CalendarDayBuckets.buckets(rows:[(1,4,3)],from:2,to:5),[:])
    }
    func testEdgeCase() {
    XCTAssertEqual(CalendarDayBuckets.buckets(rows: [(5, 2, 6), (7, 5, 5)], from: 4, to: 6), [4: [5], 5: [5, 7], 6: [5]])
    XCTAssertEqual(CalendarDayBuckets.buckets(rows: [(3, 6, 2)], from: 1, to: 9), [:])
    XCTAssertEqual(CalendarDayBuckets.buckets(rows: [], from: 1, to: 3), [:])
}
}
