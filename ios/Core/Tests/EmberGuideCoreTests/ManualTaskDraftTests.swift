import XCTest
@testable import EmberGuideCore
final class ManualTaskDraftTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualTaskDraft.valid(name:"Read",course:"a",ids:["a"],validDate:true),true)
        XCTAssertEqual(ManualTaskDraft.valid(name:" ",course:"a",ids:["a"],validDate:true),false)
    }
    func testEdgeCase() {
    let exact = String(repeating: "x", count: 255)
    let over = exact + "y"
    XCTAssertEqual(ManualTaskDraft.valid(name: exact, course: "a", ids: ["a", "b"], validDate: true), true)
    XCTAssertEqual(ManualTaskDraft.valid(name: over, course: "a", ids: ["a"], validDate: true), false)
    XCTAssertEqual(ManualTaskDraft.valid(name: "Read", course: "a", ids: ["b"], validDate: false), false)
}
}
