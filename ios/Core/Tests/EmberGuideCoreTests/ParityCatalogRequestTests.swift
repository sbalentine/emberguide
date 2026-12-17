import XCTest
@testable import EmberGuideCore
final class ParityCatalogRequestTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CatalogRequest.path(course:""), "/api/v1/courses//assignments?include%5B%5D=submission&order_by=due_at&per_page=100") }
    func testBoundary1() { XCTAssertEqual(CatalogRequest.path(course:"3.14"), "/api/v1/courses/3.14/assignments?include%5B%5D=submission&order_by=due_at&per_page=100") }
}
