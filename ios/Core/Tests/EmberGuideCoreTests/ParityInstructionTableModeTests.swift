import XCTest
@testable import EmberGuideCore
final class ParityInstructionTableModeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionTableMode.labeled(rows:[]), false) }
    func testBoundary1() { XCTAssertEqual(InstructionTableMode.labeled(rows:[["abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij","B"],["1","2"]]), true) }
}
