import XCTest
@testable import EmberGuideCore
final class ParityWeeklyModuleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeeklyModule.index(["", "Week 4"]), 0) }
    func testBoundary1() { XCTAssertEqual(WeeklyModule.index(["Week 1 resources", "Week 2"]), 1) }
}
