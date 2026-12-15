import XCTest
@testable import EmberGuideCore
final class ReviewQueueTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewQueue.indices([(true,false,false,3,"B","B"),(true,false,false,3,"A","Z"),(true,true,false,8,"A","B"),(true,false,true,9,"C","C")]),[1,0])
        XCTAssertEqual(ReviewQueue.indices([(false,false,false,nil,"A","x")]),[])
    }
    func testEdgeCase() {
    let items = [
        (low: true, reviewed: false, hidden: false, time: 5, course: "A", title: "a"),
        (low: true, reviewed: false, hidden: false, time: 10, course: "A", title: "b")
    ]
    XCTAssertEqual(ReviewQueue.indices(items), [1, 0])
}
}
