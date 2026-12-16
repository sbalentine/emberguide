import XCTest
@testable import EmberGuideCore
final class ParityModuleRefreshPlanTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleRefreshPlan.indices(rows:[(true,nil,-1),(true,nil,3600),(true,true,3600)]), [1]) }
    func testBoundary1() { XCTAssertEqual(ModuleRefreshPlan.indices(rows:[]), []) }
}
