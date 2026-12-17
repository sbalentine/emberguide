import XCTest
@testable import EmberGuideCore
final class SubmissionLookupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionLookup.value(data:["1":["2":"yes"]],course:"1",assignment:"2"),"yes")
        XCTAssertNil(SubmissionLookup.value(data:["1":["2":"yes"]],course:nil,assignment:"2"))
    }
    func testEdgeCase() {
    let data = ["7": ["8": "token-abc"]]
    XCTAssertEqual(SubmissionLookup.value(data: data, course: "7", assignment: "8"), "token-abc")
    XCTAssertNil(SubmissionLookup.value(data: data, course: "7", assignment: "9"))
    XCTAssertNil(SubmissionLookup.value(data: data, course: nil, assignment: "8"))
}
}
