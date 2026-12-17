import XCTest
@testable import EmberGuideCore
final class ParityGradeCategoryBudgetTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeCategoryBudget.accepts(mode: "points", weights: [0.0, 0.0]), true) }
    func testBoundary1() { XCTAssertEqual(GradeCategoryBudget.accepts(mode: "points", weights: [100.000002]), false) }
}
