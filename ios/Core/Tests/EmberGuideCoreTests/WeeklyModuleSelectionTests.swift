import XCTest
@testable import EmberGuideCore
final class WeeklyModuleSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeeklyModuleSelection.selected(names:["Resources","Week"],items:[[],["Page","Quiz","Discussion"]]),[1,2])
        XCTAssertEqual(WeeklyModuleSelection.selected(names:["Week"],items:[["SubHeader","Page"]]),[1])
    }
    func testEdgeCase() {
        XCTAssertEqual(WeeklyModuleSelection.selected(names: ["Resources", "Week"], items: [["SubHeader"], ["Assignment", "Quiz"]]), [0, 1])
        XCTAssertEqual(WeeklyModuleSelection.selected(names: ["Week"], items: [["Discussion", "SubHeader", "Page"]]), [0])
        XCTAssertEqual(WeeklyModuleSelection.selected(names: [], items: [["Quiz"]]), [])
    }
}
