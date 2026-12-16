import XCTest
@testable import EmberGuideCore
final class ParityFeedMissingTransitionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(FeedMissingTransitions.events(old:["b"], new:[]), [["assignment_no_longer_missing","b"]]) }
    func testBoundary1() { XCTAssertEqual(FeedMissingTransitions.events(old:[], new:["x","y","x"]), [["assignment_missing","x"],["assignment_missing","y"]]) }
}
