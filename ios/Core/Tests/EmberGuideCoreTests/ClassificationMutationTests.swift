import XCTest
@testable import EmberGuideCore
final class ClassificationMutationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassificationMutation.approved(choices:["a":"B","b":"C"],assigned:[:],sent:["a":"A","b":"B"],eligible:["a":"A","b":"X"]),["a":"B"])
        XCTAssertEqual(ClassificationMutation.approved(choices:["a":"B"],assigned:["a":"C"],sent:["a":"X"],eligible:["a":"X"]),[:])
    }
    func testEdgeCase() {
    let result = ClassificationMutation.approved(choices: ["a": "B"], assigned: ["a": "A"], sent: ["a": "A"], eligible: ["a": "A"])
    XCTAssertEqual(result, [:])
}
}
