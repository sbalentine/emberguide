import XCTest
@testable import EmberGuideCore
final class LinkedPageFetchPlanTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LinkedPageFetchPlan.paths(links:["a",nil,"a","b","c","d"],age:["b":3599,"d":3600],prefetched:["c"]),["a","d"])
        XCTAssertEqual(LinkedPageFetchPlan.paths(links:[],age:[:],prefetched:[]),[])
    }
    func testEdgeCase() {
    let links: [String?] = ["a", "b", "a"]
    let age: [String: Int] = ["b": 3599]
    let prefetched: [String] = []
    XCTAssertEqual(LinkedPageFetchPlan.paths(links: links, age: age, prefetched: prefetched), ["a"])
}
}
