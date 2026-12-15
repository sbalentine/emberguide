import XCTest
@testable import EmberGuideCore

final class SummaryTests: XCTestCase {
    func testMatchesRubyDemoSnapshot() throws {
        let url = try XCTUnwrap(Bundle.emberGuideCore.url(forResource:"canvas_cache",withExtension:"json"))
        let summary = try DashboardSummary.demo(DashboardDecoder.decode(data: Data(contentsOf:url)))
        XCTAssertEqual(summary.cards.map(\.name),["Art","Language Arts","Mathematics","Music","Physical Education","Science"])
        XCTAssertEqual(summary.cards.map(\.percent),[94,86,78,87.5,91,84])
        XCTAssertEqual(summary.cards.map(\.letter),["A","B","C+","B+","A-","B"])
        XCTAssertEqual(summary.cards.map { $0.rows.count },[31,12,8,8,14,8])
        XCTAssertEqual(summary.nextWork.compactMap { $0["course"] },["Mathematics","Science","Social Studies","Music"])
        XCTAssertEqual(summary.nextWork.first?["priority"],"2")
        XCTAssertEqual(summary.reviewIDs.count,3)
        XCTAssertEqual(Set(summary.reviewIDs),Set(summary.reviewKeys.map { String($0.split(separator:":")[0]) }))
        XCTAssertEqual(summary.greeting,"Good evening, Emberlynn!")
        XCTAssertEqual(summary.extraWork.compactMap { $0["name"] },["Practice C Major Scale"])
    }
}
