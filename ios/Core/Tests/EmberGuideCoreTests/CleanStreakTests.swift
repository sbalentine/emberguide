import XCTest
@testable import EmberGuideCore
final class CleanStreakTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CleanStreak.count(["1970-01-02":0,"1970-01-01":0],asOf:Date(timeIntervalSince1970:259200)),2)
        XCTAssertEqual(CleanStreak.count([:],asOf:Date()),0)
    }
    func testEdgeCase() {
    XCTAssertEqual(CleanStreak.count(["1970-01-02": 0, "1970-01-01": 0], asOf: Date(timeIntervalSince1970: 259200)), 2)
    XCTAssertEqual(CleanStreak.count([:], asOf: Date()), 0)
    XCTAssertEqual(CleanStreak.count(["1970-01-08": 0, "1970-01-07": 0, "1970-01-06": 1, "1970-01-05": 0], asOf: Date(timeIntervalSince1970: 604800)), 2)
}
}
