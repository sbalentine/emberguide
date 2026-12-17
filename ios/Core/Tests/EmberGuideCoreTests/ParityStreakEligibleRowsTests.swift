import XCTest
@testable import EmberGuideCore
final class ParityStreakEligibleRowsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(StreakEligibleRows.indices(rows:[]), []) }
    func testBoundary1() { XCTAssertEqual(StreakEligibleRows.indices(rows:[(6,true,false,"submitted"),(6,false,false,nil),(3,false,true,nil)]), [2]) }
}
