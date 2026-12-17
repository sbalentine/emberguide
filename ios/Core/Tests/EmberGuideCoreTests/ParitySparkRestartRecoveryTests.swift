import XCTest
@testable import EmberGuideCore
final class ParitySparkRestartRecoveryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkRestartRecovery.recover(statuses:["pending"]), ["interrupted"]) }
    func testBoundary1() { XCTAssertEqual(SparkRestartRecovery.recover(statuses:["running","pending","completed"]), ["running","interrupted","completed"]) }
}
