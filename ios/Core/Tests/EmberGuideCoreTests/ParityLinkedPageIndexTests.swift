import XCTest
@testable import EmberGuideCore
final class ParityLinkedPageIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(LinkedPageIndex.merge(known:[("a","one"),("a","two")], week:[]), ["a":"two"]) }
    func testBoundary1() { XCTAssertEqual(LinkedPageIndex.merge(known:[("","x")], week:[("","y"),("c","z")]), ["c":"z"]) }
}
