import XCTest
@testable import EmberGuideCore
final class ParityInstructionTableRowsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionTableRows.pairs(headers:["A","B","C"], cells:["1","2","3"]), [["A","1"],["B","2"],["C","3"]]) }
    func testBoundary1() { XCTAssertEqual(InstructionTableRows.pairs(headers:["A","B"], cells:["",""]), []) }
}
