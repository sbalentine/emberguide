import XCTest
@testable import EmberGuideCore
final class DueChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DueChanges.indices([(true,nil,nil),(false,nil,Date(timeIntervalSince1970:1)),(true,Date(timeIntervalSince1970:2),nil)]),[2])
        XCTAssertEqual(DueChanges.indices([]),[])
    }
    func testEdgeCase() {
    let items: [(known: Bool, before: Date?, after: Date?)] = [
        (true, nil, Date(timeIntervalSince1970: 10)),
        (false, Date(timeIntervalSince1970: 1), nil),
        (true, Date(timeIntervalSince1970: 4), Date(timeIntervalSince1970: 4))
    ]
    XCTAssertEqual(DueChanges.indices(items), [0])
}
}
