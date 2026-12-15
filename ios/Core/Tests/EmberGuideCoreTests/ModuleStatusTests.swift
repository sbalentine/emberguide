import XCTest
@testable import EmberGuideCore
final class ModuleStatusTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleStatus.label("graded",true,false,true,true),"Excused")
        XCTAssertEqual(ModuleStatus.label("graded",false,false,true,false),"Missing")
        XCTAssertEqual(ModuleStatus.label("pending_review",false,true,false,false),"Turned in late")
        XCTAssertNil(ModuleStatus.label(nil,false,false,false,false))
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleStatus.label(nil, true, true, false, false), "Turned in late")
        XCTAssertEqual(ModuleStatus.label(nil, true, false, false, false), "Turned in")
        XCTAssertEqual(ModuleStatus.label("unsubmitted", false, false, true, false), "Missing")
        XCTAssertNil(ModuleStatus.label("unsubmitted", false, false, false, false))
    }
}
