import XCTest
@testable import EmberGuideCore
final class ParityAssignmentDestinationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(AssignmentDestination.route(content: true, url: ""), "instructions") }
    func testBoundary1() { XCTAssertEqual(AssignmentDestination.route(content: false, url: "https://school.example.test/assignments/42", ), "canvas") }
}
