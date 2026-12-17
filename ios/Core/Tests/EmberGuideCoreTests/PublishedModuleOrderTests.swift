import XCTest
@testable import EmberGuideCore
final class PublishedModuleOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PublishedModuleOrder.indices(rows:[(true,2),(false,0),(nil,nil),(true,2)]),[2,0,3])
        XCTAssertEqual(PublishedModuleOrder.indices(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(Bool?, Int?)] = [(false, 5), (true, 1), (nil, 3)]
    XCTAssertEqual(PublishedModuleOrder.indices(rows: rows), [1, 2])
}
}
