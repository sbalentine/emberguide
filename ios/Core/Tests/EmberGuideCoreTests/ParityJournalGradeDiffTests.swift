import XCTest
@testable import EmberGuideCore
final class ParityJournalGradeDiffTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalGradeDiff.types(old:["a":0.0], new:["a":0.0, "b":7.5]), ["b":"grade_posted"]) }
    func testBoundary1() { XCTAssertEqual(JournalGradeDiff.types(old:["x":9.0, "y":4.0], new:["x":9.0, "y":1.5]), ["y":"grade_changed"]) }
}
