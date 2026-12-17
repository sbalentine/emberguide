import XCTest
@testable import EmberGuideCore
final class SparkLinkedPageTextTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkLinkedPageText.lines(title:"A",url:"B",block:"",error:"Oops"),["Linked class page: A (B)","  Oops"])
        XCTAssertEqual(SparkLinkedPageText.lines(title:"X",url:"Y",block:"!",error:nil),["Linked class page: X (Y)!"])
    }
    func testEdgeCase() {
    let result = SparkLinkedPageText.lines(title: "Lesson", url: "http://x", block: "notes", error: "bad")
    XCTAssertEqual(result, ["Linked class page: Lesson (http://x)notes", "  bad"])
    XCTAssertTrue(result[1].hasPrefix("  "))
}
}
