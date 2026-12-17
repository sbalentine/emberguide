import XCTest
@testable import EmberGuideCore
final class FeedMissingTransitionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedMissingTransitions.events(old:["a","c"],new:["b","c"]),[["assignment_missing","b"],["assignment_no_longer_missing","a"]])
        XCTAssertEqual(FeedMissingTransitions.events(old:nil,new:["b"]),[])
    }
    func testEdgeCase() {
    let result = FeedMissingTransitions.events(old: ["a", "b", "a"], new: ["b", "c", "b"])
    XCTAssertEqual(result, [["assignment_missing", "c"], ["assignment_no_longer_missing", "a"]])
}
}
