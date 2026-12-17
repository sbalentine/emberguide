import XCTest
@testable import EmberGuideCore
final class SparkModuleIndentTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkModuleIndent.line(depth:8,title:"T",details:"Quiz"),"      - T (Quiz)")
        XCTAssertEqual(SparkModuleIndent.line(depth:0,title:"X",details:"Page"),"- X (Page)")
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkModuleIndent.line(depth: 8, title: "T", details: "Quiz"), "      - T (Quiz)")
    XCTAssertEqual(SparkModuleIndent.line(depth: 0, title: "X", details: "Page"), "- X (Page)")
    XCTAssertEqual(SparkModuleIndent.line(depth: -5, title: "A", details: "B"), "- A (B)")
    XCTAssertEqual(SparkModuleIndent.line(depth: 3, title: "C", details: "D"), "      - C (D)")
}
}
