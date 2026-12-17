import XCTest
@testable import EmberGuideCore
final class ModuleOutstandingGroupsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleOutstandingGroups.counts(groups:[["done","late",nil],["missing"],[]]),[1,1,0])
        XCTAssertEqual(ModuleOutstandingGroups.counts(groups:[]),[])
    }
    func testEdgeCase() {
    let result = ModuleOutstandingGroups.counts(groups: [[nil, "missing", "done", "late", "graded"], [], ["review"]])
    XCTAssertEqual(result, [3, 0, 1])
}
}
