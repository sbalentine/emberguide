import XCTest
@testable import EmberGuideCore
final class QuizMappingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(QuizMapping.index(items:[("Quiz","q",true,nil),("Quiz","u",false,nil)]),["q":""])
        XCTAssertEqual(QuizMapping.index(items:[("Page","q",true,"a"),("Quiz","r",true,"b")]),["r":"b"])
    }
    func testEdgeCase() {
    let items: [(String, String?, Bool, String?)] = [
        ("Quiz", "z", true, "first"),
        ("Quiz", "z", true, nil),
        ("Page", "z", true, "ignored")
    ]
    let result = QuizMapping.index(items: items)
    XCTAssertEqual(result["z"], "")
    XCTAssertEqual(result.keys.sorted(), ["z"])
}
}
