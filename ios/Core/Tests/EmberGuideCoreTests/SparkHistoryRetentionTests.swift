import XCTest
@testable import EmberGuideCore
final class SparkHistoryRetentionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkHistoryRetention.prunable(rows:[("a",2,false),("b",1,true),("c",3,false)],before:3),["a"])
        XCTAssertEqual(SparkHistoryRetention.prunable(rows:[],before:5),[])
    }
    func testEdgeCase() {
        let rows: [(String, Int, Bool)] = [("z", 9, false), ("y", 9, false), ("x", 4, true)]
        XCTAssertEqual(SparkHistoryRetention.prunable(rows: rows, before: 9), [])
        XCTAssertEqual(SparkHistoryRetention.prunable(rows: rows, before: 10), ["z", "y"])
    }
}
