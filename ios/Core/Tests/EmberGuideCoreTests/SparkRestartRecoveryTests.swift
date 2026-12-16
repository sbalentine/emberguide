import XCTest
@testable import EmberGuideCore
final class SparkRestartRecoveryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkRestartRecovery.recover(statuses:["pending","completed","failed"]),["interrupted","completed","failed"])
        XCTAssertEqual(SparkRestartRecovery.recover(statuses:[]),[])
    }
    func testEdgeCase() {
    let recovered = SparkRestartRecovery.recover(statuses: ["interrupted", "pending", "failed", "pending"])
    XCTAssertEqual(recovered, ["interrupted", "interrupted", "failed", "interrupted"])
}
}
