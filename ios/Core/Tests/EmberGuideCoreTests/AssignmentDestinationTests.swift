import XCTest
@testable import EmberGuideCore
final class AssignmentDestinationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(AssignmentDestination.route(content:true,url:"x"),"instructions")
        XCTAssertEqual(AssignmentDestination.route(content:false,url:nil),"plain")
        XCTAssertEqual(AssignmentDestination.route(content:false,url:"x"),"canvas")
    }
    func testEdgeCase() {
    XCTAssertEqual(AssignmentDestination.route(content: true, url: nil), "instructions")
    XCTAssertEqual(AssignmentDestination.route(content: false, url: ""), "canvas")
}
}
