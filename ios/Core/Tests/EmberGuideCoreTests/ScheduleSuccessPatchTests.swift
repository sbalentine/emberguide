import XCTest
@testable import EmberGuideCore
final class ScheduleSuccessPatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduleSuccessPatch.apply(state:["x":"y"],kind:"digest",day:"d",success:true),["x":"y","last_digest_sent_on":"d"])
        XCTAssertEqual(ScheduleSuccessPatch.apply(state:[:],kind:"backup",day:"d",success:false),[:])
    }
    func testEdgeCase() {
    let result = ScheduleSuccessPatch.apply(state: ["a": "b"], kind: "backup", day: "2024-01-01", success: true)
    XCTAssertEqual(result["last_backup_sent_on"], "2024-01-01")
    XCTAssertEqual(result["a"], "b")
}
}
