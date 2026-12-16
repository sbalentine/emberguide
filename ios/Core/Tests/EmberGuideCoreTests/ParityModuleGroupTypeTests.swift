import XCTest
@testable import EmberGuideCore
final class ParityModuleGroupTypeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleGroupType.kind(level:0, children:[(0,true)]), "section") }
    func testBoundary1() { XCTAssertEqual(ModuleGroupType.kind(level:1, children:[(1,true),(1,true)]), "note") }
}
