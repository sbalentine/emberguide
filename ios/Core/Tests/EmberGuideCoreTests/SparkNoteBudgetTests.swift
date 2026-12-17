import XCTest
@testable import EmberGuideCore
final class SparkNoteBudgetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkNoteBudget.valid(student:"ab",notes:["cd"],perNote:2,total:4),true)
        XCTAssertEqual(SparkNoteBudget.valid(student:"abc",notes:[],perNote:2,total:9),false)
        XCTAssertEqual(SparkNoteBudget.valid(student:"a",notes:["b"],perNote:2,total:1),false)
    }
    func testEdgeCase() {
    let manyNotes = Array(repeating: "ab", count: 101)
    XCTAssertEqual(SparkNoteBudget.valid(student: "a", notes: manyNotes, perNote: 2, total: 1000), false)
}
}
