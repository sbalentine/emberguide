import XCTest
@testable import EmberGuideCore
final class ParityWeeklyModuleSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeeklyModuleSelection.selected(names:["RESOURCES","Week"], items:[["SubHeader"],["Assignment"]]), [0]) }
    func testBoundary1() { XCTAssertEqual(WeeklyModuleSelection.selected(names:["Week"], items:[[]]), []) }
}
