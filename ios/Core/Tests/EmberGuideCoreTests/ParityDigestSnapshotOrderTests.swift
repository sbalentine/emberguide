import XCTest
@testable import EmberGuideCore
final class ParityDigestSnapshotOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestSnapshotOrder.indices(rows:[(89.5,false,"Beta"),(90.4,false,"alpha"),(89.5,false,"Alpha")]), [2,0,1]) }
    func testBoundary1() { XCTAssertEqual(DigestSnapshotOrder.indices(rows:[(89.45,false,"Zed"),(89.5,false,"Yan"),(nil,true,"Xed")]), [1,0,2]) }
}
