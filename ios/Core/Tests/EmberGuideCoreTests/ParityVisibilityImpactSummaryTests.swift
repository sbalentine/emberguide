import XCTest
@testable import EmberGuideCore
final class ParityVisibilityImpactSummaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(VisibilityImpactSummary.counts(ids:[5], assignments:[], reviews:[5,5,6], upcoming:[6]), [0,2,0]) }
    func testBoundary1() { XCTAssertEqual(VisibilityImpactSummary.counts(ids:[7,8], assignments:[7,8,9], reviews:[8], upcoming:[]), [2,1,0]) }
}
