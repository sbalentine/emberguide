import XCTest
@testable import EmberGuideCore
final class ParityCalendarDayBucketsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CalendarDayBuckets.buckets(rows:[(1,3,3),(2,3,5)],from:3,to:3), [3:[1,2]]) }
    func testBoundary1() { XCTAssertEqual(CalendarDayBuckets.buckets(rows:[(1,5,3),(2,2,4)],from:2,to:5), [2:[2],3:[2],4:[2]]) }
}
