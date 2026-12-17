import XCTest
@testable import EmberGuideCore
final class LinkedPageIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LinkedPageIndex.merge(known:[("p","old")],week:[("p","new"),("b","ok")]),["p":"new","b":"ok"])
        XCTAssertEqual(LinkedPageIndex.merge(known:[],week:[]),[:])
    }
    func testEdgeCase() {
    let merged = LinkedPageIndex.merge(known: [("a", "one")], week: [("a", "two"), ("a", "three")])
    XCTAssertEqual(merged.count, 1)
    XCTAssertEqual(merged["a"], "three")
    XCTAssertTrue(LinkedPageIndex.merge(known: [("", "x")], week: []).isEmpty)
}
}
