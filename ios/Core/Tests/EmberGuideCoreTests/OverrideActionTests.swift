import XCTest
@testable import EmberGuideCore
final class OverrideActionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(OverrideAction.action(found:false,complete:false,before:[],now:[]),"keep")
        XCTAssertEqual(OverrideAction.action(found:true,complete:false,before:[],now:["2","4",nil]),"baseline")
        XCTAssertEqual(OverrideAction.action(found:true,complete:true,before:["2","4",nil],now:["2","4","today"]),"remove")
        XCTAssertEqual(OverrideAction.action(found:true,complete:true,before:["2","4",nil],now:["2","4",nil]),"keep")
    }
    func testEdgeCase() {
    XCTAssertEqual(OverrideAction.action(found: false, complete: false, before: [], now: []), "keep")
    XCTAssertEqual(OverrideAction.action(found: true, complete: false, before: [], now: ["2", "4", nil]), "baseline")
    XCTAssertEqual(OverrideAction.action(found: true, complete: true, before: ["2", "4", nil], now: ["2", "4", "today"]), "remove")
    XCTAssertEqual(OverrideAction.action(found: true, complete: true, before: ["2", "4", nil], now: ["2", "4", nil]), "keep")
    XCTAssertEqual(OverrideAction.action(found: true, complete: true, before: ["1"], now: ["1", "2"]), "remove")
}
}
