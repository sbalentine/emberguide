import XCTest
@testable import EmberGuideCore
final class ParityModuleScoreSumsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleScoreSums.totals(rows:[(3.5,7.0),(-2.0,4.0),(nil,3.0)]), [1.5, 11.0]) }
    func testBoundary1() { XCTAssertEqual(ModuleScoreSums.totals(rows:[(0.0,0.0),(5.0,-2.0),(2.5,2.5)]), [2.5, 2.5]) }
}
