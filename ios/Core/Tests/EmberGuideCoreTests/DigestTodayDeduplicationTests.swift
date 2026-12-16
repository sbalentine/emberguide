import XCTest
@testable import EmberGuideCore
final class DigestTodayDeduplicationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestTodayDeduplication.indices(rows:[(1,nil,"Lab",true),(1,nil,"Lab",false),(1,nil,"Lab",false),(2,nil,"Lab",false)]),[1,3])
        XCTAssertEqual(DigestTodayDeduplication.indices(rows:[]),[])
    }
    func testEdgeCase() {
    let rows = [(1, nil, "Lab", false), (1, nil, "Lab", false), (2, 5, "Quiz", false), (2, 5, "Quiz", true)]
    XCTAssertEqual(DigestTodayDeduplication.indices(rows: rows), [0, 2])
}
}
