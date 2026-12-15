import XCTest
@testable import EmberGuideCore
final class OnTimeStreakTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(OnTimeStreak.length([(1,false,true,true,false),(3,false,true,false,false),(4,true,true,true,false),(2,false,true,false,false)]),2)
        XCTAssertEqual(OnTimeStreak.length([(nil,false,true,false,false)]),0)
    }
    func testEdgeCase() {
    let rows: [(due: Int?, excused: Bool, submitted: Bool, late: Bool, missing: Bool)] = [
        (due: 6, excused: false, submitted: true, late: false, missing: false),
        (due: 5, excused: false, submitted: true, late: true, missing: false),
        (due: 4, excused: false, submitted: true, late: false, missing: false)
    ]
    XCTAssertEqual(OnTimeStreak.length(rows), 1)
}
}
