import XCTest
@testable import EmberGuideCore
final class ModuleLocksTests: XCTestCase {
    func testContract() {
        XCTAssertNil(ModuleLocks.state(false,unlock:nil,close:1,now:2,done:false))
        XCTAssertEqual(ModuleLocks.state(true,unlock:3,close:1,now:2,done:false),"upcoming")
        XCTAssertNil(ModuleLocks.state(true,unlock:nil,close:1,now:1,done:true))
        XCTAssertEqual(ModuleLocks.state(true,unlock:nil,close:nil,now:2,done:false),"locked")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleLocks.state(true, unlock: nil, close: 5, now: 2, done: false), "locked")
    XCTAssertNil(ModuleLocks.state(true, unlock: 2, close: 1, now: 2, done: true))
    XCTAssertEqual(ModuleLocks.state(true, unlock: 3, close: 3, now: 3, done: false), "closed")
}
}
