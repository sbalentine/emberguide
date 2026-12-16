import XCTest
@testable import EmberGuideCore
final class ParitySparkIdleGuardTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(SparkIdleGuard.message(statuses:["Pending"])) }
    func testBoundary1() { XCTAssertEqual(SparkIdleGuard.message(statuses:["pending","completed","failed"]), "Spark is still answering in this conversation. Wait for it to finish.") }
}
