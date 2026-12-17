import XCTest
@testable import EmberGuideCore
final class ParityLinkedPageSourcesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LinkedPageSources.indices(rows:[]), []) }
    func testBoundary1() { XCTAssertEqual(LinkedPageSources.indices(rows:[("Page",nil,true),("Page",false,false),("Page",nil,true)]), [0, 2]) }
}
