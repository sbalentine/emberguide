import XCTest
@testable import EmberGuideCore
final class SparkLinkedPagesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkLinkedPages.urls(groups:[["b","a"],["a","c"]]),["b","a","c"])
        XCTAssertEqual(SparkLinkedPages.urls(groups:[]),[])
    }
    func testEdgeCase() {
    let groups = [["a", "a", "b"], ["b", "c", "a"]]
    XCTAssertEqual(SparkLinkedPages.urls(groups: groups), ["a", "b", "c"])
    XCTAssertEqual(SparkLinkedPages.urls(groups: [["x", "y"]]), ["x", "y"])
}
}
