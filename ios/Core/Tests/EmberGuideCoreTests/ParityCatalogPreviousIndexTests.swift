import XCTest
@testable import EmberGuideCore
final class ParityCatalogPreviousIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CatalogPreviousIndex.map(ids:["10","20","10"]), ["10":2,"20":1]) }
    func testBoundary1() { XCTAssertEqual(CatalogPreviousIndex.map(ids:["a","a","a"]), ["a":2]) }
}
