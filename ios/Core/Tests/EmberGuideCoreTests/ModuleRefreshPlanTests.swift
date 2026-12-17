import XCTest
@testable import EmberGuideCore
final class ModuleRefreshPlanTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleRefreshPlan.indices(rows:[(true,nil,3599),(true,false,3600),(true,true,nil),(true,nil,nil)]),[1,3])
        XCTAssertEqual(ModuleRefreshPlan.indices(rows:[(false,nil,nil)]),[])
    }
    func testEdgeCase() {
    let rows: [(Bool, Bool?, Int?)] = [(true, nil, 3600), (true, false, 0), (false, false, 7200)]
    XCTAssertEqual(ModuleRefreshPlan.indices(rows: rows), [0])
}
}
