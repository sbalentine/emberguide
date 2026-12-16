import XCTest
@testable import EmberGuideCore
final class ParityTrendChronologyTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(TrendChronology.indices(rows:[(nil,7,0,0),(nil,7,5,2),(4,nil,1,0)]), [2, 0, 1]) }
    func testBoundary1() { XCTAssertEqual(TrendChronology.indices(rows:[]), []) }
}
