import XCTest
@testable import EmberGuideCore
final class ManualTaskMoveTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualTaskMove.move(owners:["x":"a"],task:"x",to:"b",valid:["b"]),["x":"b"])
        XCTAssertNil(ManualTaskMove.move(owners:[:],task:"x",to:"a",valid:["a"]))
    }
    func testEdgeCase() {
        let source = ["x": "a"]
        XCTAssertNil(ManualTaskMove.move(owners: source, task: "x", to: "z", valid: ["a"]))
        XCTAssertEqual(source["x"], "a")
    }
}
