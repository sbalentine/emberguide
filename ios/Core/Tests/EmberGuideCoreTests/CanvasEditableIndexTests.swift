import XCTest
@testable import EmberGuideCore
final class CanvasEditableIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CanvasEditableIndex.indices(rows:[("a",true),("a",false),(nil,false),("a",false)]),[1])
        XCTAssertEqual(CanvasEditableIndex.indices(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(String?, Bool)] = [("a", false), ("b", false), ("a", false), (nil, false), ("c", true)]
    XCTAssertEqual(CanvasEditableIndex.indices(rows: rows), [0, 1])
}
}
