import XCTest
@testable import EmberGuideCore

final class ModuleContentPathTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleContentPath.path("12","Page",nil,"A B/C"),"/api/v1/courses/12/pages/A+B%2FC")
        XCTAssertEqual(ModuleContentPath.path("2","Quiz","3",nil),"/api/v1/courses/2/quizzes/3")
        XCTAssertNil(ModuleContentPath.path("4","File","3",nil))
    }

    func testEdgeCase() {
        XCTAssertEqual(ModuleContentPath.path("é","Discussion","a+b",nil),"/api/v1/courses/%C3%A9/discussion_topics/a%2Bb")
    }
}
