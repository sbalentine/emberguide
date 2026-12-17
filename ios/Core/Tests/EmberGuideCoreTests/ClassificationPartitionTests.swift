import XCTest
@testable import EmberGuideCore
final class ClassificationPartitionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassificationPartition.groups(keys:["x","x","y"],assigned:["y":"A"]),[["y"],["x"]])
        XCTAssertEqual(ClassificationPartition.groups(keys:[],assigned:[:]),[[],[]])
    }
    func testEdgeCase() {
    let result = ClassificationPartition.groups(keys: ["a", "a", "b", "b", "c"], assigned: ["b": "B"])
    XCTAssertEqual(result, [["b"], ["a", "c"]])
    XCTAssertEqual(result[0].count, 1)
    XCTAssertEqual(result[1], ["a", "c"])
    XCTAssertEqual(ClassificationPartition.groups(keys: ["z"], assigned: [:]), [[], ["z"]])
}
}
