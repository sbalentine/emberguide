import XCTest
@testable import EmberGuideCore
final class ParityPlannerIdentifiersTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PlannerIdentifiers.values(nil, nil, nil, nil, nil, nil), [nil, nil]) }
    func testBoundary1() { XCTAssertEqual(PlannerIdentifiers.values(nil, nil, "c", nil, "e", "f"), ["c", "e"]) }
}
