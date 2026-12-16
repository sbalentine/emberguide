import XCTest
@testable import EmberGuideCore
final class ParityModuleCatalogRequestTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleCatalogRequest.path(course:""), "/api/v1/courses//modules?include%5B%5D=items&include%5B%5D=content_details&per_page=100") }
    func testBoundary1() { XCTAssertEqual(ModuleCatalogRequest.path(course:"50%"), "/api/v1/courses/50%25/modules?include%5B%5D=items&include%5B%5D=content_details&per_page=100") }
}
