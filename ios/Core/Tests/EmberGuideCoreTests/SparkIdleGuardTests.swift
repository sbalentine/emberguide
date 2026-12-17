import XCTest
@testable import EmberGuideCore
final class SparkIdleGuardTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkIdleGuard.message(statuses:["failed","pending"]),"Spark is still answering in this conversation. Wait for it to finish.")
        XCTAssertNil(SparkIdleGuard.message(statuses:["interrupted","completed"]))
    }
    func testEdgeCase() {
    XCTAssertNil(SparkIdleGuard.message(statuses: []))
    XCTAssertEqual(SparkIdleGuard.message(statuses: ["pending"]), "Spark is still answering in this conversation. Wait for it to finish.")
}
}
