import XCTest
@testable import EmberGuideCore
final class ParityCatalogFailuresTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CatalogFailures.errors(visible:["x","y"], success:[]), ["x":"Could not refresh assignments.","y":"Could not refresh assignments."]) }
    func testBoundary1() { XCTAssertEqual(CatalogFailures.errors(visible:["a","b","c"], success:["a","c"]), ["b":"Could not refresh assignments."]) }
}
