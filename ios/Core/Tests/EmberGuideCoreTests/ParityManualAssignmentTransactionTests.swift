import XCTest
@testable import EmberGuideCore
final class ParityManualAssignmentTransactionTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ManualAssignmentTransaction.apply(items:["a":["x":"y"]],action:"delete_assignment",id:"b",fields:[:])) }
    func testBoundary1() { XCTAssertEqual(ManualAssignmentTransaction.apply(items:["a":["x":"y"]],action:"create_assignment",id:"b",fields:["title":"Quiz"]), ["a":["x":"y"],"b":["title":"Quiz"]]) }
}
