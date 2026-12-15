import XCTest
@testable import EmberGuideCore
final class ModuleEventMergeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleEventMerge.indices([("a","1","Hi")],candidates:[("a","1","Other"),("a",nil," HI "),("b","1","Hi")]),[2])
        XCTAssertEqual(ModuleEventMerge.indices([],candidates:[("a",nil,"A"),("a",nil,"B"),("a","3","a")]),[0,1])
    }
    func testEdgeCase() {
    let known: [(String, String?, String)] = [("a", "1", "Hi")]
    let candidates: [(String, String?, String)] = [("a", "2", "HI"), ("b", "2", "Hi")]
    XCTAssertEqual(ModuleEventMerge.indices(known, candidates: candidates), [1])
}
}
