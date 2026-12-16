import XCTest
@testable import EmberGuideCore
final class InstructionLoadPlanTests: XCTestCase {
    func testContract() {
        XCTAssertNil(InstructionLoadPlan.route(found:true,loadable:false,cached:true))
        XCTAssertEqual(InstructionLoadPlan.route(found:true,loadable:true,cached:false),"fetch")
        XCTAssertEqual(InstructionLoadPlan.route(found:true,loadable:true,cached:true),"cached")
    }
    func testEdgeCase() {
    XCTAssertNil(InstructionLoadPlan.route(found: false, loadable: true, cached: true))
    XCTAssertNil(InstructionLoadPlan.route(found: true, loadable: false, cached: false))
    XCTAssertEqual(InstructionLoadPlan.route(found: true, loadable: true, cached: false), "fetch")
}
}
