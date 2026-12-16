import XCTest
@testable import EmberGuideCore
final class GradeCategoryBudgetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeCategoryBudget.accepts(mode:"weighted",weights:[50,50.0000001]),true)
        XCTAssertEqual(GradeCategoryBudget.accepts(mode:"weighted",weights:[]),false)
        XCTAssertEqual(GradeCategoryBudget.accepts(mode:"points",weights:[-1,2]),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(GradeCategoryBudget.accepts(mode: "points", weights: []))
    XCTAssertFalse(GradeCategoryBudget.accepts(mode: "weighted", weights: [0, 0]))
}
}
