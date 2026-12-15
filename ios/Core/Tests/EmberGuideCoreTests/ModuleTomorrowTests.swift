import XCTest
@testable import EmberGuideCore
final class ModuleTomorrowTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleTomorrow.include(1,status:"late"),false)
        XCTAssertEqual(ModuleTomorrow.include(1,status:nil),true)
        XCTAssertEqual(ModuleTomorrow.include(0,status:"missing"),false)
        XCTAssertEqual(ModuleTomorrow.include(1,status:"done"),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(ModuleTomorrow.include(1, status: "incomplete"))
    XCTAssertFalse(ModuleTomorrow.include(2, status: nil))
}
}
