import XCTest
@testable import EmberGuideCore
final class ParityCanvasEditableIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CanvasEditableIndex.indices(rows:[("x",true),("x",false),("y",false),("x",false)]), [1,2]) }
    func testBoundary1() { XCTAssertEqual(CanvasEditableIndex.indices(rows:[(nil,false),("b",true),("b",false)]), [2]) }
}
