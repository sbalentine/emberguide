import XCTest
@testable import EmberGuideCore
final class ParityCatalogLookupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CatalogLookup.index(course:"math", id:"2", rows:[("math","2"),("sci","2"),("math","3")]), 0) }
    func testBoundary1() { XCTAssertNil(CatalogLookup.index(course:"math", id:"", rows:[("math",""),("math","1")])) }
}
