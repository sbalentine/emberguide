import XCTest
@testable import EmberGuideCore
final class ParityScheduledAttemptLedgerTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduledAttemptLedger.mark(previous: ["digest": ["2026-01-01"], "backup": ["2026-01-02"]], kind: "backup", day: "2026-01-03", due: true), ["digest": ["2026-01-01"], "backup": ["2026-01-02", "2026-01-03"]]) }
    func testBoundary1() { XCTAssertEqual(ScheduledAttemptLedger.mark(previous: ["digest": []], kind: "digest", day: "2026-01-05", due: false), ["digest": []]) }
}
