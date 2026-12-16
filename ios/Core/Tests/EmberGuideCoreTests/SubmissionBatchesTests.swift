import XCTest
@testable import EmberGuideCore
final class SubmissionBatchesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionBatches.chunks(ids:["1","2","1"]),[["1","2"]])
        XCTAssertEqual(SubmissionBatches.chunks(ids:[]),[])
    }
    func testEdgeCase() {
    let many = (0..<101).map { "id-\($0)" }
    let result = SubmissionBatches.chunks(ids: many + ["id-0"])
    XCTAssertEqual(result.count, 3)
    XCTAssertEqual(result[0].count, 50)
    XCTAssertEqual(result[1].count, 50)
    XCTAssertEqual(result[2], ["id-100"])
    XCTAssertEqual(SubmissionBatches.chunks(ids: ["b", "a", "b", "a"]), [["b", "a"]])
    XCTAssertEqual(SubmissionBatches.chunks(ids: ["only"]), [["only"]])
}
}
