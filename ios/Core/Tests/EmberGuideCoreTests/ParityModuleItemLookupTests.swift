import XCTest
@testable import EmberGuideCore
final class ParityModuleItemLookupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleItemLookup.position(modules:[["a","b","c"],["c","d"]],id:"c"), [0,2]) }
    func testBoundary1() { XCTAssertEqual(ModuleItemLookup.position(modules:[[],["","a"]],id:""), [1,0]) }
}
