import XCTest
@testable import EmberGuideCore
final class ParityGroupSummaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GroupSummary.summary([true, false, true]), "3 items · 2 of 3 assignments done") }
    func testBoundary1() { XCTAssertEqual(GroupSummary.summary([nil, nil]), "2 items") }
}
