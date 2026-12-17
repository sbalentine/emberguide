import XCTest
@testable import EmberGuideCore
final class InstructionTableRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionTableRows.pairs(headers:["A","B"],cells:["","2"]),[["B","2"]])
        XCTAssertEqual(InstructionTableRows.pairs(headers:["X"],cells:[""]),[])
    }
    func testEdgeCase() {
    let result = InstructionTableRows.pairs(headers: ["A", "B", "C"], cells: ["1", "", "3"])
    XCTAssertEqual(result, [["A", "1"], ["C", "3"]])
}
}
