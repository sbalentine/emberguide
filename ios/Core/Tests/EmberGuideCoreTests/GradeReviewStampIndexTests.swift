import XCTest
@testable import EmberGuideCore
final class GradeReviewStampIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeReviewStampIndex.preserve(stamps:["a":"t","b":"u"],old:["a":[1,2]],current:["a":[1,3]]),["b":"u"])
        XCTAssertEqual(GradeReviewStampIndex.preserve(stamps:["a":"t"],old:["a":[1,2]],current:["a":[1,2]]),["a":"t"])
    }
    func testEdgeCase() {
    XCTAssertEqual(GradeReviewStampIndex.preserve(stamps: ["a": "t"], old: [:], current: ["a": [1, 2]]), [:])
}
}
