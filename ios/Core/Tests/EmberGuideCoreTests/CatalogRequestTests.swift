import XCTest
@testable import EmberGuideCore
final class CatalogRequestTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CatalogRequest.path(course:"42"),"/api/v1/courses/42/assignments?include%5B%5D=submission&order_by=due_at&per_page=100")
        XCTAssertEqual(CatalogRequest.path(course:"a%20b"),"/api/v1/courses/a%20b/assignments?include%5B%5D=submission&order_by=due_at&per_page=100")
    }
    func testEdgeCase() {
    let result = CatalogRequest.path(course: "1_0")
    XCTAssertTrue(result.hasPrefix("/api/v1/courses/1_0/assignments?"))
    XCTAssertTrue(result.hasSuffix("order_by=due_at&per_page=100"))
}
}
