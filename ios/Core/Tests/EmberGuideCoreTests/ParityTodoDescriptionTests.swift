import XCTest
@testable import EmberGuideCore
final class ParityTodoDescriptionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(TodoDescription.text(" ", "notes"), " ") }
    func testBoundary1() { XCTAssertEqual(TodoDescription.text(nil, ""), "") }
}
