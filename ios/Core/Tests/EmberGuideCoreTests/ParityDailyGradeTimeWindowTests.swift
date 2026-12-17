import XCTest
@testable import EmberGuideCore
final class ParityDailyGradeTimeWindowTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyGradeTimeWindow.indices(times:[], now:604800), []) }
    func testBoundary1() { XCTAssertEqual(DailyGradeTimeWindow.indices(times:[302400, 604800, 604800, 604801], now:604800), [2,1,0]) }
}
