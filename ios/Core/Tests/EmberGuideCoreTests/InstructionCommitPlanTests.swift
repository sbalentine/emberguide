import XCTest
@testable import EmberGuideCore
final class InstructionCommitPlanTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionCommitPlan.targets(current:false,refreshIdle:true),[])
        XCTAssertEqual(InstructionCommitPlan.targets(current:true,refreshIdle:false),["memory"])
        XCTAssertEqual(InstructionCommitPlan.targets(current:true,refreshIdle:true),["memory","disk"])
    }
    func testEdgeCase() {
    let both = InstructionCommitPlan.targets(current: true, refreshIdle: true)
    XCTAssertEqual(both, ["memory", "disk"])
    XCTAssertEqual(both.last, "disk")
    let memoryOnly = InstructionCommitPlan.targets(current: true, refreshIdle: false)
    XCTAssertEqual(memoryOnly, ["memory"])
    XCTAssertNotEqual(both, memoryOnly)
}
}
