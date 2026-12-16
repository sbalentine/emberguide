import XCTest
@testable import EmberGuideCore
final class ParityModuleCompletedCountsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleCompletedCounts.totals(rows: [(7, "done"), (7, "missing"), (8, "late")]), [7: 1, 8: 1]) }
    func testBoundary1() { XCTAssertEqual(ModuleCompletedCounts.totals(rows: [(2, "late"), (2, "late"), (2, "done")]), [2: 3]) }
}
