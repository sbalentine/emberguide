import XCTest
@testable import EmberGuideCore
final class MissingStreakRecordTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(MissingStreakRecord.best(days:[0,0,nil,0,1,0]),2)
        XCTAssertEqual(MissingStreakRecord.best(days:[]),0)
    }
    func testEdgeCase() {
        XCTAssertEqual(MissingStreakRecord.best(days: [nil, nil, 0, 0, 0, nil, 0]), 3)
        XCTAssertEqual(MissingStreakRecord.best(days: [nil, 1, 2, 3]), 0)
    }
}
