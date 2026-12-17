import XCTest
@testable import EmberGuideCore
final class ParityPlannerTitleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PlannerTitle.title(nil, nil, "C", "D"), "C") }
    func testBoundary1() { XCTAssertEqual(PlannerTitle.title("   ", nil, nil, "D"), "   ") }
}
