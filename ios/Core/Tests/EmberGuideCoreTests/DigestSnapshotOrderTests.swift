import XCTest
@testable import EmberGuideCore

final class DigestSnapshotOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestSnapshotOrder.indices(rows:[(nil,true,"Z"),(89.5,false,"B"),(90.1,false,"A"),(nil,false,"X")]),[2,1,0])
        XCTAssertEqual(DigestSnapshotOrder.indices(rows:[]),[])
    }
    func testEdgeCase() {
        let rows: [(Double?, Bool, String)] = [
            (nil,true,"A"), (0,false,"B"), (-1,false,"C"),
            (0,false,"B"), (nil,false,"D"), (101,false,"Z")
        ]
        XCTAssertEqual(DigestSnapshotOrder.indices(rows:rows),[5,1,3,2,0])
    }
}
