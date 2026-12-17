import XCTest
@testable import EmberGuideCore
final class ParitySparkResumeQuestionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkResumeQuestions.questions(rows:[("interrupted","")]), [""]) }
    func testBoundary1() { XCTAssertEqual(SparkResumeQuestions.questions(rows:[("success","Retry"),("interrupted","Again")]), ["Again"]) }
}
