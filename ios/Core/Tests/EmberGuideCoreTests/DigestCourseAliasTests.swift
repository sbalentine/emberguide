import XCTest
@testable import EmberGuideCore
final class DigestCourseAliasTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestCourseAlias.name(id:"1",aliases:["1":"Art"],fallback:"X"),"Art")
        XCTAssertEqual(DigestCourseAlias.name(id:"2",aliases:[:],fallback:"Y"),"Y")
    }
    func testEdgeCase() {
        XCTAssertEqual(DigestCourseAlias.name(id: "7", aliases: ["7": ""], fallback: "Z"), "")
        XCTAssertNotEqual(DigestCourseAlias.name(id: "7", aliases: ["8": "B"], fallback: "Z"), "B")
    }
}
