import XCTest
@testable import EmberGuideCore
final class DailyGradeTimeWindowTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyGradeTimeWindow.indices(times:[0,604800,604801,nil,-1],now:604800),[1,0])
        XCTAssertEqual(DailyGradeTimeWindow.indices(times:[1,1],now:3),[1,0])
    }
    func testEdgeCase() {
    let times: [Double?] = [nil, 604800, 604800, 604801]
    XCTAssertEqual(DailyGradeTimeWindow.indices(times: times, now: 604800), [2, 1])
}
}
