import XCTest
@testable import EmberGuideCore
final class ModuleItemsRequestTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleItemsRequest.path(course:"1",module:"2"),"/api/v1/courses/1/modules/2/items?include%5B%5D=content_details&per_page=100")
        XCTAssertEqual(ModuleItemsRequest.path(course:"a",module:"b"),"/api/v1/courses/a/modules/b/items?include%5B%5D=content_details&per_page=100")
    }
    func testEdgeCase() {
    let result = ModuleItemsRequest.path(course: "a b", module: "c/d")
    XCTAssertEqual(result, "/api/v1/courses/a%20b/modules/c%2Fd/items?include%5B%5D=content_details&per_page=100")
    XCTAssertEqual(ModuleItemsRequest.path(course: "", module: "").prefix("/api/v1/courses//modules//items?include%5B%5D=content_details&per_page=100".count), "/api/v1/courses//modules//items?include%5B%5D=content_details&per_page=100")
}
}
