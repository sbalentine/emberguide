import XCTest
@testable import EmberGuideCore
final class CanvasEditSourcesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CanvasEditSources.flatten(grades:["x"],submissions:[["y"],["z"]],missing:["a"],upcoming:["x"]),["x","y","z","a","x"])
        XCTAssertEqual(CanvasEditSources.flatten(grades:[],submissions:[],missing:[],upcoming:[]),[])
    }
    func testEdgeCase() {
    let merged = CanvasEditSources.flatten(grades: ["a", "b"], submissions: [["b"], ["c"]], missing: [], upcoming: ["a"])
    XCTAssertEqual(merged, ["a", "b", "b", "c", "a"])
    XCTAssertEqual(merged.count, 5)
    XCTAssertEqual(merged.first, "a")
    XCTAssertEqual(merged.last, "a")
}
}
