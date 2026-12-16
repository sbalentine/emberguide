import XCTest
@testable import EmberGuideCore
final class SparkCourseAliasesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkCourseAliases.merge(names:["1":"A","2":"B"],aliases:["1":"C"]),["1":"C","2":"B"])
        XCTAssertEqual(SparkCourseAliases.merge(names:[:],aliases:["3":"X"]),["3":"X"])
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkCourseAliases.merge(names: ["1": "A", "2": "B"], aliases: ["1": "C"]), ["1": "C", "2": "B"])
    XCTAssertEqual(SparkCourseAliases.merge(names: [:], aliases: ["3": "X"]), ["3": "X"])
    XCTAssertEqual(SparkCourseAliases.merge(names: ["a": "A"], aliases: [:]), ["a": "A"])
}
}
