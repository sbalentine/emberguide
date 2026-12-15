import XCTest
@testable import EmberGuideCore
final class DailyRepeatsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyRepeats.days(start:2,interval:3,count:4,until:8),[5,8])
        XCTAssertEqual(DailyRepeats.days(start:1,interval:0,count:nil,until:nil),[2])
        XCTAssertEqual(DailyRepeats.days(start:5,interval:1,count:1,until:nil),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(DailyRepeats.days(start: 2, interval: 3, count: 4, until: 8), [5, 8])
    XCTAssertEqual(DailyRepeats.days(start: 1, interval: 0, count: nil, until: nil), [2])
    XCTAssertEqual(DailyRepeats.days(start: 5, interval: 1, count: 1, until: nil), [])
    XCTAssertEqual(DailyRepeats.days(start: 0, interval: 2, count: nil, until: 5), [2, 4])
    XCTAssertEqual(DailyRepeats.days(start: 3, interval: -4, count: 3, until: nil), [4, 5])
    XCTAssertEqual(DailyRepeats.days(start: 7, interval: 1, count: nil, until: 7), [])
    XCTAssertEqual(DailyRepeats.days(start: Int.max, interval: 1, count: 2, until: nil), [])
}
}
