import XCTest
@testable import EmberGuideCore
final class ScheduledAttemptLedgerTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduledAttemptLedger.mark(previous:["backup":["x"]],kind:"backup",day:"y",due:true),["backup":["x","y"]])
        XCTAssertEqual(ScheduledAttemptLedger.mark(previous:[:],kind:"digest",day:"x",due:false),[:])
    }
    func testEdgeCase() {
    let first = ScheduledAttemptLedger.mark(previous: [:], kind: "digest", day: "2026-01-01", due: true)
    XCTAssertEqual(first, ["digest": ["2026-01-01"]])
    let repeated = ScheduledAttemptLedger.mark(previous: first, kind: "digest", day: "2026-01-01", due: true)
    XCTAssertEqual(repeated, ["digest": ["2026-01-01"]])
    let skipped = ScheduledAttemptLedger.mark(previous: ["backup": ["b"]], kind: "digest", day: "2026-01-02", due: false)
    XCTAssertEqual(skipped, ["backup": ["b"]])
}
}
