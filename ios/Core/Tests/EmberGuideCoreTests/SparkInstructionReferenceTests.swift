import XCTest
@testable import EmberGuideCore
final class SparkInstructionReferenceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkInstructionReference.suffix(course:"a",id:"1",shown:["a:1"],block:"x"),"\n  Instructions: listed under This week in class.")
        XCTAssertEqual(SparkInstructionReference.suffix(course:"a",id:"1",shown:["b:1"],block:"x"),"x")
    }
    func testEdgeCase() {
    let result = SparkInstructionReference.suffix(course: "a", id: "1", shown: ["a:11", "a:10"], block: "fallback")
    XCTAssertEqual(result, "fallback")
}
}
