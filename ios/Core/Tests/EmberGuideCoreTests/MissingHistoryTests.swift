import XCTest
@testable import EmberGuideCore
final class MissingHistoryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(MissingHistory.record([0:3,1:4,401:2],day:401,count:0),[1:4,401:0])
        XCTAssertEqual(MissingHistory.record([:],day:0,count:1),[0:1])
    }
    func testEdgeCase() {
    XCTAssertEqual(MissingHistory.record([0: 3], day: 401, count: 0), [401: 0])
}
}
