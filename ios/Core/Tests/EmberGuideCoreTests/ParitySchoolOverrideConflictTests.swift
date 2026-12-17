import XCTest
@testable import EmberGuideCore
final class ParitySchoolOverrideConflictTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolOverrideConflict.message(closures:["a","b","c"], school:["c","b"]), "c cannot be both a school day and a no-school day.") }
    func testBoundary1() { XCTAssertNil(SchoolOverrideConflict.message(closures:["a"], school:[])) }
}
