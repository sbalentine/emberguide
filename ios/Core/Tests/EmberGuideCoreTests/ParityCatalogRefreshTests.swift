import XCTest
@testable import EmberGuideCore
final class ParityCatalogRefreshTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CatalogRefresh.merge(visible:["c1","c2"], previous:["c1":["a1","a2"]], success:["c2":[]]), ["c1":["a1","a2"], "c2":[]]) }
    func testBoundary1() { XCTAssertEqual(CatalogRefresh.merge(visible:["c3","c4"], previous:["c4":["b2"]], success:["c3":["b3"]]), ["c3":["b3"], "c4":["b2"]]) }
}
