import XCTest
@testable import EmberGuideCore
final class ParityModuleItemsRequestTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleItemsRequest.path(course:"100%", module:"50%"), "/api/v1/courses/100%25/modules/50%25/items?include%5B%5D=content_details&per_page=100") }
    func testBoundary1() { XCTAssertEqual(ModuleItemsRequest.path(course:"a&b", module:"c#d"), "/api/v1/courses/a%26b/modules/c%23d/items?include%5B%5D=content_details&per_page=100") }
}
