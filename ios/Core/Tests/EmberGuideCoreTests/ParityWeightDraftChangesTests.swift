import XCTest
@testable import EmberGuideCore
final class ParityWeightDraftChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightDraftChanges.changed(old:["a":0.0, "b":0.0], new:["a":0.0]), ["b"]) }
    func testBoundary1() { XCTAssertEqual(WeightDraftChanges.changed(old:["z":1.0, "a":2.0, "m":3.0], new:["a":2.0, "m":4.0, "z":5.0]), ["m", "z"]) }
}
