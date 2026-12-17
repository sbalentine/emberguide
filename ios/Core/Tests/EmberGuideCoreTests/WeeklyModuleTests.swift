import XCTest
@testable import EmberGuideCore
final class WeeklyModuleTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeeklyModule.index(["Class Resources","Week 3","Week 2"]),1)
        XCTAssertNil(WeeklyModule.index(["RESOURCES"]))
        XCTAssertNil(WeeklyModule.index([]))
    }
    func testEdgeCase() {
    XCTAssertEqual(WeeklyModule.index(["resources intro", "Week 1"]), 1)
    XCTAssertEqual(WeeklyModule.index(["Resources", "resources", "Week 9"]), 2)
    XCTAssertNil(WeeklyModule.index(["no resources here", "more resources"]))
}
}
