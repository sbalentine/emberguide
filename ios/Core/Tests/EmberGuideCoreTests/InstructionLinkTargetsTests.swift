import XCTest
@testable import EmberGuideCore
final class InstructionLinkTargetsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionLinkTargets.indices(links:["x","b","b"],saved:["a","b","b"]),[nil,1,1])
        XCTAssertEqual(InstructionLinkTargets.indices(links:[],saved:[]),[])
    }
    func testEdgeCase() {
    let result = InstructionLinkTargets.indices(links: ["a", "c", "a"], saved: ["a", "b", "a"])
    XCTAssertEqual(result.count, 3)
    XCTAssertEqual(result[0], 0)
    XCTAssertNil(result[1])
    XCTAssertEqual(result[2], 0)
}
}
