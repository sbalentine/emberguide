import XCTest
@testable import EmberGuideCore
final class SparkEventTextTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkEventText.line(course:nil,fallback:"Art",name:"Draw",due:nil,status:"Late"),"- Art: Draw (due no date; Late)")
        XCTAssertEqual(SparkEventText.line(course:"A",fallback:"B",name:"Exam",due:"Fri",status:"Soon"),"- A: Exam (due Fri; Soon)")
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkEventText.line(course: nil, fallback: nil, name: "Quiz", due: nil, status: "Done"), "- : Quiz (due no date; Done)")
}
}
