import XCTest
@testable import EmberGuideCore
final class SchoolOverrideMergeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolOverrideMerge.merge(closures:["a","a"],school:["b"]),["a":"no_school","b":"school"])
        XCTAssertNil(SchoolOverrideMerge.merge(closures:["a"],school:["a"]))
    }
    func testEdgeCase() {
    let merged = SchoolOverrideMerge.merge(closures: ["mon", "mon"], school: ["tue", "wed"])
    XCTAssertEqual(merged?["mon"], "no_school")
    XCTAssertEqual(merged?["tue"], "school")
    XCTAssertEqual(merged?["wed"], "school")
    XCTAssertNil(merged?["thu"])
    let empty = SchoolOverrideMerge.merge(closures: [], school: [])
    XCTAssertEqual(empty?.count, 0)
}
}
