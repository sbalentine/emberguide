import XCTest
@testable import EmberGuideCore
final class ModuleRefreshTimesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleRefreshTimes.merge(visible:["a","b"],success:["a"],prior:["b":1,"c":2],now:3),["a":3,"b":1])
        XCTAssertEqual(ModuleRefreshTimes.merge(visible:["a"],success:[],prior:[:],now:5),[:])
    }
    func testEdgeCase() {
    let merged = ModuleRefreshTimes.merge(visible: ["x", "y"], success: ["x"], prior: ["y": 7, "z": 9], now: 11)
    XCTAssertEqual(merged, ["x": 11, "y": 7])
    XCTAssertFalse(merged.keys.contains("z"))
}
}
