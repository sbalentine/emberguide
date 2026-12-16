import XCTest
@testable import EmberGuideCore
final class ParityManualTaskDraftTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualTaskDraft.valid(name:"Read", course:"b", ids:["a","b"], validDate:true), true) }
    func testBoundary1() { XCTAssertEqual(ManualTaskDraft.valid(name:"Read", course:"a", ids:[], validDate:true), false) }
}
