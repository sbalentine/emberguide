import XCTest
@testable import EmberGuideCore
final class SparkMessagesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkMessages.clean([("system","bad"),("assistant","old"),("user"," Q ")]),[["role":"user","content":"Q"]])
        XCTAssertNil(SparkMessages.clean([("user","a"),("assistant","b")]))
        XCTAssertNil(SparkMessages.clean([]))
    }
    func testEdgeCase() {
    let long = String(repeating: "a", count: 2500)
    let result = SparkMessages.clean([("user", long)])
    XCTAssertEqual(result?.count, 1)
    XCTAssertEqual(result?.first?["content"]?.count, 2000)
    XCTAssertEqual(result?.first?["role"], "user")

    let many: [(role: String, content: String)] = (0..<15).map { i in
        ("user", "q\(i)")
    }
    XCTAssertEqual(SparkMessages.clean(many)?.count, 12)
    XCTAssertEqual(SparkMessages.clean(many)?.first?["content"], "q3")
}
}
