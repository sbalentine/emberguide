import XCTest
@testable import EmberGuideCore
final class SparkTurnPatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkTurnPatch.merge(turn:["id":"x","status":"pending"],changes:["status":"completed"],stamp:"t"),["id":"x","status":"completed","updated_at":"t"])
        XCTAssertEqual(SparkTurnPatch.merge(turn:[:],changes:["updated_at":"bad"],stamp:"now"),["updated_at":"now"])
    }
    func testEdgeCase() {
    let base = ["id": "t9", "status": "pending", "note": "keep"]
    let result = SparkTurnPatch.merge(
        turn: base,
        changes: ["status": "done", "updated_at": "ignored"],
        stamp: "2024-01-01T00:00:00.000000"
    )
    XCTAssertEqual(result["status"], "done")
    XCTAssertEqual(result["note"], "keep")
    XCTAssertEqual(result["id"], "t9")
    XCTAssertEqual(result["updated_at"], "2024-01-01T00:00:00.000000")
    XCTAssertEqual(base["updated_at"], nil, "stamp must not mutate the caller's dictionary")
    let onlyStamp = SparkTurnPatch.merge(turn: [:], changes: [:], stamp: "s")
    XCTAssertEqual(onlyStamp, ["updated_at": "s"])
}
}
