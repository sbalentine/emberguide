import XCTest
@testable import EmberGuideCore
final class SparkInstructionIndentTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkInstructionIndent.block(normalized:"A\nB",indent:" "),"\n   Instructions:\n     A\n     B")
        XCTAssertEqual(SparkInstructionIndent.block(normalized:"",indent:""),"")
    }
    func testEdgeCase() {
    let result = SparkInstructionIndent.block(normalized: "A\n\nB", indent: "  ")
    XCTAssertEqual(result, "\n    Instructions:\n      A\n      \n      B")
    XCTAssertTrue(result.contains("      \n"))
}
}
