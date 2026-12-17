import XCTest
@testable import EmberGuideCore
final class ParityAssignmentFormUpdatesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(AssignmentFormUpdates.extract(["a":"x","b":""], fields: ["k1":"a","k2":"b"]), ["k1":"x","k2":""]) }
    func testBoundary1() { XCTAssertEqual(AssignmentFormUpdates.extract([:], fields: ["k1":"a"]), [:]) }
}
