import XCTest
@testable import EmberGuideCore
final class CatalogLookupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CatalogLookup.index(course:"a",id:"1",rows:[("b","1"),("a","1")]),1)
        XCTAssertNil(CatalogLookup.index(course:"",id:"1",rows:[("","1")]))
    }
    func testEdgeCase() {
    XCTAssertNil(CatalogLookup.index(course: "a", id: "2", rows: [("a", "1")]))
    XCTAssertEqual(CatalogLookup.index(course: "a", id: "1", rows: [("a", "1"), ("a", "1")]), 0)
}
}
