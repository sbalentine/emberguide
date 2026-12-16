import XCTest
@testable import EmberGuideCore
final class ParityModuleRequirementTransitionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleRequirementTransition.completed(before:[3:false, 10:false], after:[3:true, 10:false, 8:true]), [3]) }
    func testBoundary1() { XCTAssertEqual(ModuleRequirementTransition.completed(before:[6:false, 4:false, 9:false], after:[4:true, 6:true, 9:false]), [4, 6]) }
}
