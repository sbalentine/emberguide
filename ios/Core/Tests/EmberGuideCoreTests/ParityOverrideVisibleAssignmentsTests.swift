import XCTest
@testable import EmberGuideCore
final class ParityOverrideVisibleAssignmentsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(OverrideVisibleAssignments.ids(rows:[(1,3),(2,1),(3,2)], hiddenClasses:[], hiddenItems:[]), [3,1,2]) }
    func testBoundary1() { XCTAssertEqual(OverrideVisibleAssignments.ids(rows:[(9,1),(9,2)], hiddenClasses:[9], hiddenItems:[]), []) }
}
