import XCTest
@testable import EmberGuideCore
final class ParityModuleContentPathTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleContentPath.path("7", "Page", nil, ""), "/api/v1/courses/7/pages/") }
    func testBoundary1() { XCTAssertEqual(ModuleContentPath.path("3", "Discussion", "%", nil), "/api/v1/courses/3/discussion_topics/%25") }
}
