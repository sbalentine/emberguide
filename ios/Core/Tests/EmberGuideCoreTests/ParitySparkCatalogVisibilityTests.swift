import XCTest
@testable import EmberGuideCore
final class ParitySparkCatalogVisibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkCatalogVisibility.indices(rows:[], visible:["a"]), []) }
    func testBoundary1() { XCTAssertEqual(SparkCatalogVisibility.indices(rows:[("b",true,false),("a",true,false),("b",true,true)], visible:["a","b"]), [0, 1]) }
}
