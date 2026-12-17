import XCTest
@testable import EmberGuideCore
final class ParityWeightedUnassignedNoticeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedUnassignedNotice.text(categories:[nil]), "Provisional grade: 1 uncategorized graded assignment excluded. Assign categories to update.") }
    func testBoundary1() { XCTAssertNil(WeightedUnassignedNotice.text(categories:["a","b","c"])) }
}
