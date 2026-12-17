import XCTest
@testable import EmberGuideCore
final class TrendChronologyTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(TrendChronology.indices(rows:[(nil,3,1,0),(1,4,0,1),(nil,nil,2,2),(2,nil,nil,2)]),[1,0])
        XCTAssertEqual(TrendChronology.indices(rows:[(1,nil,0,-1)]),[])
    }
    func testEdgeCase() {
    let rows: [(Int?, Int?, Double?, Double?)] = [(3, nil, 2, -5), (1, nil, 4, 0)]
    XCTAssertEqual(TrendChronology.indices(rows: rows), [1])
}
}
