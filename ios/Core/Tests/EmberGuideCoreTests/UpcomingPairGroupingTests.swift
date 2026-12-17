import XCTest
@testable import EmberGuideCore
final class UpcomingPairGroupingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(UpcomingPairGrouping.groups(rows:[(1,2),(nil,4),(1,3),(2,nil)]),[1:[2,3]])
        XCTAssertEqual(UpcomingPairGrouping.groups(rows:[]),[:])
    }
    func testEdgeCase() {
    let grouped = UpcomingPairGrouping.groups(rows: [(3, 7), (3, 7), (nil, 9), (4, nil)])
    XCTAssertEqual(grouped[3], [7, 7])
    XCTAssertNil(grouped[4])
    XCTAssertEqual(grouped.count, 1)
}
}
