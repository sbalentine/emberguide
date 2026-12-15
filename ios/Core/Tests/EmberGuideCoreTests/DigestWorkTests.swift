import XCTest
@testable import EmberGuideCore
final class DigestWorkTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestWork.indices([("A","1","Z",3,20,false),("A","1","Z",3,10,false),("B","1","A",3,20,false),("B","2","B",3,2,true)],day:3),[2,0])
        XCTAssertEqual(DigestWork.indices([],day:0),[])
    }
    func testEdgeCase() {
    let rows = [("A", "1", "B", 7, 50, false), ("A", "1", "A", 7, 50, false), ("C", "1", "C", 7, 10, false), ("A", "2", "D", 7, 1, true)]
    XCTAssertEqual(DigestWork.indices(rows, day: 7), [2, 0])
    XCTAssertEqual(DigestWork.indices(rows, day: 9), [])
}
}
