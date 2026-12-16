import XCTest
@testable import EmberGuideCore
final class ParityModuleRequirementRemainingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleRequirementRemaining.pending(rows: [(4, false), (5, false), (6, true)]), [4, 5]) }
    func testBoundary1() { XCTAssertEqual(ModuleRequirementRemaining.pending(rows: [(10, false)]), [10]) }
}
