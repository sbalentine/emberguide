import XCTest
@testable import EmberGuideCore
final class ParityVisibilityBulkEditTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(VisibilityBulkEdit.apply(saved:[0,-3,7], selected:[], hidden:true), [-3, 0, 7]) }
    func testBoundary1() { XCTAssertEqual(VisibilityBulkEdit.apply(saved:[12,0,-4], selected:[0,-4,-4], hidden:false), [12]) }
}
