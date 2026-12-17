import XCTest
@testable import EmberGuideCore
final class ModuleRequirementRemainingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleRequirementRemaining.pending(rows:[(1,nil),(2,false),(3,true)]),[2])
        XCTAssertEqual(ModuleRequirementRemaining.pending(rows:[]),[])
    }
    func testEdgeCase() {
    let result = ModuleRequirementRemaining.pending(rows: [(7, true), (8, nil), (9, false)])
    XCTAssertEqual(result, [9])
}
}
