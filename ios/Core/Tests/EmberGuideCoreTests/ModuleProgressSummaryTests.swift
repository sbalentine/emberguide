import XCTest
@testable import EmberGuideCore
final class ModuleProgressSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleProgressSummary.percent(statuses:["done","late",nil]),66.7)
        XCTAssertNil(ModuleProgressSummary.percent(statuses:[]))
    }
    func testEdgeCase() {
        let mixed: [String?] = ["done", nil, "late", "missing"]
        XCTAssertEqual(ModuleProgressSummary.percent(statuses: mixed), 50.0)
    }
}
