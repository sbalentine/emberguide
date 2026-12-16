import XCTest
@testable import EmberGuideCore
final class ParityDigestCourseAliasTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestCourseAlias.name(id:"3", aliases:["3":""], fallback:""), "") }
    func testBoundary1() { XCTAssertEqual(DigestCourseAlias.name(id:"9", aliases:["9":"Math 101","10":"Science"], fallback:""), "Math 101") }
}
