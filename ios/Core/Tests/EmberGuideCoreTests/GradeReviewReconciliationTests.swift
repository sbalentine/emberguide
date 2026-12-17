import XCTest
@testable import EmberGuideCore
final class GradeReviewReconciliationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeReviewReconciliation.merge(old:["a":"1","b":"2"],current:["a":"3","c":"4","d":"5"],low:["c"],removed:["b"]),["a":"3","c":"4"])
        XCTAssertEqual(GradeReviewReconciliation.merge(old:[:],current:["x":"5"],low:[],removed:[]),[:])
    }
    func testEdgeCase() {
    let merged = GradeReviewReconciliation.merge(old: ["a": "1", "b": "2"], current: ["b": "9"], low: [], removed: [])
    XCTAssertEqual(merged, ["a": "1", "b": "9"])
}
}
