import XCTest
@testable import EmberGuideCore
final class SparkCatalogVisibilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkCatalogVisibility.indices(rows:[("a",true,false),("a",true,true),("b",true,false)],visible:["a"]),[0])
        XCTAssertEqual(SparkCatalogVisibility.indices(rows:[("x",false,false)],visible:["x"]),[])
    }
    func testEdgeCase() {
    let rows = [("a", true, false), ("b", false, false), ("c", true, true), ("a", true, false)]
    let result = SparkCatalogVisibility.indices(rows: rows, visible: ["a", "b"])
    XCTAssertEqual(result, [0, 3])
}
}
