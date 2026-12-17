import XCTest
@testable import EmberGuideCore
final class ReviewIdentityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewIdentity.key(course:"1",assignment:"2"),"[\"1\",\"2\"]")
        XCTAssertEqual(ReviewIdentity.key(course:"a/b",assignment:"x"),"[\"a/b\",\"x\"]")
    }
    func testEdgeCase() {
    XCTAssertEqual(ReviewIdentity.key(course: "", assignment: ""), "[\"\",\"\"]")
}
}
