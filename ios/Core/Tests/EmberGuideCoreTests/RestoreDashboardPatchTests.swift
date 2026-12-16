import XCTest
@testable import EmberGuideCore
final class RestoreDashboardPatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(RestoreDashboardPatch.apply(previous:["x":"1"],cache:nil),["x":"1"])
        XCTAssertNil(RestoreDashboardPatch.apply(previous:["x":"1"],cache:[:]))
        XCTAssertEqual(RestoreDashboardPatch.apply(previous:["x":"1"],cache:["y":"2"]),["y":"2"])
    }
    func testEdgeCase() {
    let replaced = RestoreDashboardPatch.apply(previous: ["a": "1"], cache: ["b": "2", "c": "3"])
    XCTAssertEqual(replaced, ["b": "2", "c": "3"])
    XCTAssertNil(RestoreDashboardPatch.apply(previous: ["a": "1"], cache: [:]))
    XCTAssertEqual(RestoreDashboardPatch.apply(previous: ["z": "9"], cache: nil), ["z": "9"])
    XCTAssertNil(RestoreDashboardPatch.apply(previous: nil, cache: nil))
}
}
