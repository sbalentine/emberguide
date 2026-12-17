import XCTest
@testable import EmberGuideCore
final class InstructionTableModeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionTableMode.labeled(rows:[["A","B"],["1","2"]]),true)
        XCTAssertEqual(InstructionTableMode.labeled(rows:[["A",""],["1","2"]]),false)
        XCTAssertEqual(InstructionTableMode.labeled(rows:[["A"],["1","2"]]),false)
        XCTAssertEqual(InstructionTableMode.labeled(rows:[["A"]]),false)
    }
    func testEdgeCase() {
    let longHeader = String(repeating: "h", count: 61)
    XCTAssertFalse(InstructionTableMode.labeled(rows: [[longHeader, "B"], ["1", "2"]]))
}
}
