import XCTest
@testable import EmberGuideCore
final class ModuleTextLimitTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleTextLimit.clip(text:"abc de",limit:4),"abc…")
        XCTAssertEqual(ModuleTextLimit.clip(text:"abc",limit:3),"abc")
        XCTAssertEqual(ModuleTextLimit.clip(text:"x",limit:nil),"x")
    }
    func testBoundaries() {
        XCTAssertEqual(ModuleTextLimit.clip(text:"  a\n b",limit:5),"  a…")
        XCTAssertEqual(ModuleTextLimit.clip(text:"e\u{301}x",limit:1),"e…")
        XCTAssertEqual(ModuleTextLimit.clip(text:"a",limit:0),"…")
    }
}
