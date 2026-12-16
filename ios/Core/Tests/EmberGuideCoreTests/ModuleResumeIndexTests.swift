import XCTest
@testable import EmberGuideCore
final class ModuleResumeIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleResumeIndex.first(statuses:["done","late",nil]),2)
        XCTAssertNil(ModuleResumeIndex.first(statuses:["done"]))
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleResumeIndex.first(statuses: ["late", "done", "missing"]), 2)
        XCTAssertNil(ModuleResumeIndex.first(statuses: []))
    }
}
