import XCTest
@testable import EmberGuideCore

final class SummaryTests: XCTestCase {
    func testMatchesRubyDemoSnapshot() throws {
        let url = try XCTUnwrap(Bundle.emberGuideCore.url(forResource:"canvas_cache",withExtension:"json"))
        let summary = try DashboardSummary.demo(DashboardDecoder.decode(data: Data(contentsOf:url)))
        XCTAssertEqual(summary.cards.map(\.name),["Art","Language Arts","Mathematics","Music","Physical Education","Science"])
        XCTAssertEqual(summary.cards.map(\.percent),[94,86,78,87.5,91,84])
        XCTAssertEqual(summary.cards.map(\.gradeBadge),["94% · A","86% · B","78% · C+","87.5% · B+","91% · A-","84% · B"])
        XCTAssertEqual(summary.cards.map(\.letter),["A","B","C+","B+","A-","B"])
        XCTAssertEqual(summary.cards.map { $0.rows.count },[31,12,8,8,14,8])
        XCTAssertEqual(summary.nextWork.compactMap { $0["course"] },["Mathematics","Science","Social Studies","Music"])
        XCTAssertEqual(summary.nextWork.first?["priority"],"2")
        XCTAssertEqual(summary.reviewIDs.count,3)
        XCTAssertEqual(Set(summary.reviewIDs),Set(summary.reviewKeys.map { String($0.split(separator:":")[0]) }))
        XCTAssertEqual(summary.greeting,"Good evening, Emberlynn!")
        XCTAssertEqual(summary.extraWork.compactMap { $0["name"] },["Practice C Major Scale"])
    }

    func testDemoInstructions() throws {
        let file = try XCTUnwrap(Bundle.emberGuideCore.url(forResource:"canvas_cache",withExtension:"json"))
        let data = try Data(contentsOf:file)
        let summary = try DashboardSummary.demo(DashboardDecoder.decode(data:data))
        XCTAssertEqual(summary.nextWork.first?["instructions"], "")
        XCTAssertNil(summary.nextWork.last?["instructions"])
        var json = try XCTUnwrap(JSONSerialization.jsonObject(with:data) as? [String:Any])
        var events = try XCTUnwrap(json["upcoming"] as? [[String:Any]])
        var assignment = try XCTUnwrap(events[0]["assignment"] as? [String:Any])
        assignment["description"] = "##  Chapter 2\n\nRead pages 8–9\nTake notes"
        events[0]["assignment"] = assignment
        json["upcoming"] = events
        let changed = try DashboardSummary.demo(DashboardDecoder.decode(data:JSONSerialization.data(withJSONObject:json)))
        let blocks = InstructionParagraphs.blocks(text: try XCTUnwrap(changed.nextWork.first?["instructions"]))
        XCTAssertNil(InstructionEmptyState.message(blocks: blocks))
        XCTAssertEqual(InstructionHeading.title(block:blocks[0]),"Chapter 2")
        XCTAssertEqual(blocks.last,"Read pages 8–9\nTake notes")
    }
}
