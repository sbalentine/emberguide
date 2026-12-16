import XCTest
@testable import EmberGuideCore
final class ModuleRequirementTransitionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleRequirementTransition.completed(before:[2:false],after:[2:true,3:true]),[2])
        XCTAssertEqual(ModuleRequirementTransition.completed(before:[:],after:[:]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(
            ModuleRequirementTransition.completed(before: [1: false, 4: false], after: [1: false, 4: true, 7: true]),
            [4]
        )
        XCTAssertEqual(
            ModuleRequirementTransition.completed(before: [3: true], after: [3: false]),
            []
        )
        XCTAssertEqual(
            ModuleRequirementTransition.completed(before: [5: false, 2: false], after: [2: true, 5: true]),
            [2, 5]
        )
    }
}
