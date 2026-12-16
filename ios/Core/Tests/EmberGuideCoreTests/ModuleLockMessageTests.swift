import XCTest
@testable import EmberGuideCore
final class ModuleLockMessageTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleLockMessage.label(state:"upcoming",date:"Today",time:"9 AM",reason:""),"Opens Today · 9 AM")
        XCTAssertEqual(ModuleLockMessage.label(state:"closed",date:"May 1",time:"",reason:""),"Closed May 1")
        XCTAssertEqual(ModuleLockMessage.label(state:"locked",date:"",time:"",reason:""),"Locked in Canvas")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleLockMessage.label(state: "locked", date: "", time: "", reason: "Final exam"), "Locked: Final exam")
}
}
