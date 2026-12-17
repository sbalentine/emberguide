import XCTest
@testable import EmberGuideCore
final class ParityScheduleSuccessPatchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduleSuccessPatch.apply(state:["last_backup_sent_on":"2023-12-31","mode":"weekly"], kind:"backup", day:"2024-12-31", success:true), ["last_backup_sent_on":"2024-12-31","mode":"weekly"]) }
    func testBoundary1() { XCTAssertEqual(ScheduleSuccessPatch.apply(state:["digest_recipients":"a@b.example","last_digest_sent_on":"2024-01-01"], kind:"digest", day:"2024-01-02", success:false), ["digest_recipients":"a@b.example","last_digest_sent_on":"2024-01-01"]) }
}
