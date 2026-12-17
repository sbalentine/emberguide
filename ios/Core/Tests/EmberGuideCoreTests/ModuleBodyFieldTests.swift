import XCTest
@testable import EmberGuideCore
final class ModuleBodyFieldTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleBodyField.key(kind:"Discussion"),"message")
        XCTAssertEqual(ModuleBodyField.key(kind:"Page"),"body")
        XCTAssertEqual(ModuleBodyField.key(kind:"Quiz"),"description")
        XCTAssertNil(ModuleBodyField.key(kind:"File"))
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleBodyField.key(kind: "Assignment"), "description")
}
}
