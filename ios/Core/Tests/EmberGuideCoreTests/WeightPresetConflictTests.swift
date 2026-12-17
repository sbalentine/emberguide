import XCTest
@testable import EmberGuideCore
final class WeightPresetConflictTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightPresetConflict.conflicts(existing:["Test"],incoming:[" Quiz ","test","quiz"]),[1,2])
        XCTAssertEqual(WeightPresetConflict.conflicts(existing:[],incoming:["Lab"]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(WeightPresetConflict.conflicts(existing: ["A", "a"], incoming: ["b", "B", "c"]), [1])
    XCTAssertEqual(WeightPresetConflict.conflicts(existing: [], incoming: []), [])
    XCTAssertEqual(WeightPresetConflict.conflicts(existing: ["  Quiz  "], incoming: ["qUiz"]), [0])
}
}
