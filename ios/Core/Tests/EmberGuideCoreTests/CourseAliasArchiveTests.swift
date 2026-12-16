import XCTest
@testable import EmberGuideCore
final class CourseAliasArchiveTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseAliasArchive.pairs(names:["2":"Math","10":"Art"]),[["10","Art"],["2","Math"]])
        XCTAssertEqual(CourseAliasArchive.pairs(names:[:]),[])
    }
    func testEdgeCase() {
    let result = CourseAliasArchive.pairs(names: ["ab": "3", "a": "1", "A": "2", "": "4"])
    XCTAssertEqual(result.map { $0[0] }, ["", "A", "a", "ab"])
    XCTAssertEqual(result.map { $0[1] }, ["4", "2", "1", "3"])
}
}
