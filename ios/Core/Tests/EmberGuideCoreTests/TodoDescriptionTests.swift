import XCTest
@testable import EmberGuideCore
final class TodoDescriptionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(TodoDescription.text(nil,nil),"")
        XCTAssertEqual(TodoDescription.text(nil,"read"),"read")
        XCTAssertEqual(TodoDescription.text("","other"),"")
    }
    func testEdgeCase() {
    XCTAssertEqual(TodoDescription.text("first", "second"), "first")
}
}
