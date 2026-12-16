import XCTest
@testable import EmberGuideCore
final class SubmissionRowLookupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionRowLookup.indices(rows:[(nil,1),(2,3),(1,nil)]),["1":2,"2":1])
        XCTAssertEqual(SubmissionRowLookup.indices(rows:[(nil,nil)]),[:])
    }
    func testEdgeCase() {
    let rows: [(Int?, Int?)] = [(3, 4), (3, nil), (nil, 5)]
    let result = SubmissionRowLookup.indices(rows: rows)
    XCTAssertEqual(result["3"], 1)
    XCTAssertEqual(result["5"], 2)
    XCTAssertEqual(result.count, 2)
}
}
