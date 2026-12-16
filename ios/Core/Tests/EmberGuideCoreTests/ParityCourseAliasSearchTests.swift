import XCTest
@testable import EmberGuideCore
final class ParityCourseAliasSearchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CourseAliasSearch.ids(original:["c":"Chemistry","a":"Algebra","b":"Botany"],aliases:[:],query:"a"), ["a","b"]) }
    func testBoundary1() { XCTAssertEqual(CourseAliasSearch.ids(original:[:],aliases:[:],query:"math"), []) }
}
