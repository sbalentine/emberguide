import XCTest
@testable import EmberGuideCore
final class SparkResumeQuestionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkResumeQuestions.questions(rows:[("completed","Hi"),("interrupted","Try")]),["Try"])
        XCTAssertEqual(SparkResumeQuestions.questions(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(String, String)] = [
        ("interrupted", "Alpha"),
        ("pending", "Beta"),
        ("completed", "Gamma"),
        ("interrupted", "Alpha")
    ]
    XCTAssertEqual(SparkResumeQuestions.questions(rows: rows), ["Alpha", "Alpha"])
}
}
