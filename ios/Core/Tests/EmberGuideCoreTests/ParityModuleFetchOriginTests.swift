import XCTest
@testable import EmberGuideCore
final class ParityModuleFetchOriginTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleFetchOrigin.source(path:"a", locked:true, age:3600, prefetched:["a"]), "skip") }
    func testBoundary1() { XCTAssertEqual(ModuleFetchOrigin.source(path:"a", locked:false, age:3601, prefetched:[]), "fetch") }
}
