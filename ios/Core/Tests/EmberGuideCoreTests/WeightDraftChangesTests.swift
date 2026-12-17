import XCTest
@testable import EmberGuideCore
final class WeightDraftChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightDraftChanges.changed(old:["a":0,"b":50],new:["b":50,"c":0]),["a","c"])
        XCTAssertEqual(WeightDraftChanges.changed(old:[:],new:[:]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(WeightDraftChanges.changed(old: [:], new: ["a": 0.0]), ["a"])
    XCTAssertEqual(WeightDraftChanges.changed(old: ["a": 0.0, "b": 25.0], new: ["b": 25.0, "a": 0.0]), [])
    XCTAssertEqual(WeightDraftChanges.changed(old: ["a": 1.0, "b": 2.0, "c": 3.0], new: ["c": 3.0, "b": 2.0, "a": 4.0]), ["a"])
}
}
