import XCTest
@testable import EmberGuideCore
final class ManualDeleteImpactTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualDeleteImpact.affected(owner:["x":"a","y":"b"],course:"b"),["y"])
        XCTAssertEqual(ManualDeleteImpact.affected(owner:[:],course:"x"),[])
    }
    func testEdgeCase() {
    let owner = ["b": "z", "a": "z", "c": "y"]
    XCTAssertEqual(ManualDeleteImpact.affected(owner: owner, course: "z"), ["a", "b"])
    XCTAssertEqual(ManualDeleteImpact.affected(owner: owner, course: "y"), ["c"])
    XCTAssertEqual(ManualDeleteImpact.affected(owner: owner, course: "missing"), [])
    XCTAssertEqual(ManualDeleteImpact.affected(owner: [:], course: "z"), [])
}
}
