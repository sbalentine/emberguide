import XCTest
@testable import EmberGuideCore
final class ModuleFetchOriginTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleFetchOrigin.source(path:"a",locked:false,age:nil,prefetched:["a"]),"prefetched")
        XCTAssertEqual(ModuleFetchOrigin.source(path:nil,locked:false,age:nil,prefetched:[]),"skip")
        XCTAssertEqual(ModuleFetchOrigin.source(path:"b",locked:false,age:3600,prefetched:[]),"fetch")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleFetchOrigin.source(path: "a", locked: false, age: 3600, prefetched: ["a", "b"]), "prefetched")
    XCTAssertEqual(ModuleFetchOrigin.source(path: "a", locked: false, age: 3599, prefetched: ["a"]), "skip")
    XCTAssertEqual(ModuleFetchOrigin.source(path: nil, locked: true, age: 7200, prefetched: ["a"]), "skip")
    XCTAssertEqual(ModuleFetchOrigin.source(path: "z", locked: false, age: nil, prefetched: []), "fetch")
}
}
