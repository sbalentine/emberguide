import XCTest
@testable import EmberGuideCore
final class ParityInstructionLoadPlanTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(InstructionLoadPlan.route(found:false, loadable:false, cached:false)) }
    func testBoundary1() { XCTAssertNil(InstructionLoadPlan.route(found:false, loadable:true, cached:false)) }
}
