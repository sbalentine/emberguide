import XCTest
@testable import EmberGuideCore
final class ParityPublishedModuleOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(PublishedModuleOrder.indices(rows:[(true,-1),(true,0),(false,3),(nil,-2)]), [3,0,1]) }
    func testBoundary1() { XCTAssertEqual(PublishedModuleOrder.indices(rows:[(nil,4),(false,4),(true,4),(nil,4)]), [0,2,3]) }
}
