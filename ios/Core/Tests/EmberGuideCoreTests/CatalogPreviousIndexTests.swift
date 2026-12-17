import XCTest
@testable import EmberGuideCore
final class CatalogPreviousIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CatalogPreviousIndex.map(ids:["a","b","a"]),["a":2,"b":1])
        XCTAssertEqual(CatalogPreviousIndex.map(ids:[]),[:])
    }
    func testEdgeCase() {
    let mapped = CatalogPreviousIndex.map(ids: ["x", "y", "x", "y", "z"])
    XCTAssertEqual(mapped, ["x": 2, "y": 3, "z": 4])
}
}
