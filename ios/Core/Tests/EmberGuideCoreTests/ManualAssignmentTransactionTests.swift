import XCTest
@testable import EmberGuideCore
final class ManualAssignmentTransactionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualAssignmentTransaction.apply(items:["a":["x":"y"]],action:"delete_assignment",id:"a",fields:[:]),[:])
        XCTAssertNil(ManualAssignmentTransaction.apply(items:[:],action:"update_assignment",id:"a",fields:[:]))
        XCTAssertEqual(ManualAssignmentTransaction.apply(items:[:],action:"create_assignment",id:"a",fields:["name":"Lab"]),["a":["name":"Lab"]])
    }
    func testEdgeCase() {
    let result = ManualAssignmentTransaction.apply(items: ["a": ["x": "y"]], action: "update_assignment", id: "a", fields: ["z": "w"])
    XCTAssertEqual(result, ["a": ["z": "w"]])
}
}
