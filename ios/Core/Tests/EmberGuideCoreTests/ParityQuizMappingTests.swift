import XCTest
@testable import EmberGuideCore
final class ParityQuizMappingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(QuizMapping.index(items:[("quiz","a",true,"b"),("Quiz","a",true,"c")]), ["a":"c"]) }
    func testBoundary1() { XCTAssertEqual(QuizMapping.index(items:[]), [:]) }
}
