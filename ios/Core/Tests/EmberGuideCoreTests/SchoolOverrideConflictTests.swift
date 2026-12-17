import XCTest
@testable import EmberGuideCore
final class SchoolOverrideConflictTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolOverrideConflict.message(closures:["a","b"],school:["b","a"]),"b cannot be both a school day and a no-school day.")
        XCTAssertNil(SchoolOverrideConflict.message(closures:["a"],school:["b","b"]))
    }
    func testEdgeCase() {
    XCTAssertEqual(SchoolOverrideConflict.message(closures: ["a", "b"], school: ["b", "a"]), "b cannot be both a school day and a no-school day.")
    XCTAssertNil(SchoolOverrideConflict.message(closures: ["a"], school: ["b", "b"]))
    XCTAssertEqual(SchoolOverrideConflict.message(closures: ["x", "y"], school: ["y", "x"]), "y cannot be both a school day and a no-school day.")
}
}
