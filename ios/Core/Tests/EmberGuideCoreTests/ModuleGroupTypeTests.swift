import XCTest
@testable import EmberGuideCore
final class ModuleGroupTypeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleGroupType.kind(level:0,children:[(1,true),(1,true)]),"section")
        XCTAssertEqual(ModuleGroupType.kind(level:0,children:[(0,true),(0,true)]),"note")
        XCTAssertEqual(ModuleGroupType.kind(level:1,children:[]),"note")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleGroupType.kind(level: 0, children: [(0, false), (0, true)]), "section")
    XCTAssertEqual(ModuleGroupType.kind(level: 2, children: [(3, true), (3, false)]), "section")
}
}
