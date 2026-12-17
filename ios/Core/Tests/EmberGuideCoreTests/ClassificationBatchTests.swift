import XCTest
@testable import EmberGuideCore
final class ClassificationBatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassificationBatch.chunks(ids:["a","a","b"]),[["a","a","b"]])
        XCTAssertEqual(ClassificationBatch.chunks(ids:[]),[])
    }
    func testEdgeCase() {
    let ids = (0..<21).map { "id\($0)" }
    let result = ClassificationBatch.chunks(ids: ids)
    XCTAssertEqual(result.count, 2)
    XCTAssertEqual(result[0].count, 20)
    XCTAssertEqual(result[1], ["id20"])
}
}
