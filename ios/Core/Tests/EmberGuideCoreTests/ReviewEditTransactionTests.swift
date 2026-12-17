import XCTest
@testable import EmberGuideCore
final class ReviewEditTransactionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewEditTransaction.update(stamps:["x":"t"],key:"x",eligible:true,hidden:false,unchanged:true,reviewed:true,now:"n"),["x":"t"])
        XCTAssertNil(ReviewEditTransaction.update(stamps:[:],key:"x",eligible:true,hidden:true,unchanged:true,reviewed:true,now:"n"))
    }
    func testEdgeCase() {
    let result = ReviewEditTransaction.update(stamps: ["x": "t"], key: "x", eligible: true, hidden: false, unchanged: true, reviewed: false, now: "n")
    XCTAssertNil(result?["x"])
}
}
