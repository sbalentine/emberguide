import XCTest
@testable import EmberGuideCore
final class ModuleCatalogRequestTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleCatalogRequest.path(course:"1"),"/api/v1/courses/1/modules?include%5B%5D=items&include%5B%5D=content_details&per_page=100")
        XCTAssertEqual(ModuleCatalogRequest.path(course:"ab"),"/api/v1/courses/ab/modules?include%5B%5D=items&include%5B%5D=content_details&per_page=100")
    }
    func testEdgeCase() {
    let result = ModuleCatalogRequest.path(course: "a b/c")
    XCTAssertEqual(result, "/api/v1/courses/a%20b%2Fc/modules?include%5B%5D=items&include%5B%5D=content_details&per_page=100")
}
}
