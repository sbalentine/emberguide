import XCTest
@testable import EmberGuideCore
final class ModuleProgressTests: XCTestCase {
    func testContract() {
        XCTAssertNil(ModuleProgress.summary([nil,nil]))
        XCTAssertEqual(ModuleProgress.summary([true,nil,false]),"1 of 2 requirements complete")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleProgress.summary([true, nil, false, true]), "2 of 3 requirements complete")
    XCTAssertNil(ModuleProgress.summary([]))
    XCTAssertNil(ModuleProgress.summary([nil, nil]))
    XCTAssertEqual(ModuleProgress.summary([false]), "0 of 1 requirements complete")
    XCTAssertEqual(ModuleProgress.summary([true]), "1 of 1 requirements complete")
}
}
