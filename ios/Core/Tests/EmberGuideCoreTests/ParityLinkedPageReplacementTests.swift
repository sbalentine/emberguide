import XCTest
@testable import EmberGuideCore
final class ParityLinkedPageReplacementTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LinkedPageReplacement.pages(saved:["A","B"],resolved:[]), ["A","B"]) }
    func testBoundary1() { XCTAssertEqual(LinkedPageReplacement.pages(saved:["old"],resolved:["X",nil,"X","Y"]), ["X","X","Y"]) }
}
