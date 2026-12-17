import XCTest
@testable import EmberGuideCore
final class ParityCourseAliasArchiveTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CourseAliasArchive.pairs(names:["ALPHA":"2","Zeta":"7","alpha":"1"]), [["ALPHA","2"],["Zeta","7"],["alpha","1"]]) }
    func testBoundary1() { XCTAssertEqual(CourseAliasArchive.pairs(names:[" ":"8","-":"7","_":"9"]), [[" ","8"],["-","7"],["_","9"]]) }
}
