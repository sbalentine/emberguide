import XCTest
@testable import EmberGuideCore
final class ParityDigestMissingOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestMissingOrder.indices(rows:[(nil,"Z",false),(0,"A",false),(-1,"B",true)]), [1,0]) }
    func testBoundary1() { XCTAssertEqual(DigestMissingOrder.indices(rows:[(-2,"B",false),(-2,"A",false),(-2,"B",false)]), [1,0,2]) }
}
