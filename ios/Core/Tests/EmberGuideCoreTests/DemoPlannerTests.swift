import XCTest
@testable import EmberGuideCore

final class DemoPlannerTests: XCTestCase {
    func testEditAndReopenAfterReload() throws {
        let url = try XCTUnwrap(Bundle.emberGuideCore.url(forResource: "canvas_cache", withExtension: "json"))
        let cache = try DashboardDecoder.decode(data: Data(contentsOf: url))
        var planner = DemoPlanner(seed: cache.todo)
        XCTAssertEqual(planner.notes.count, 3)
        var note = try XCTUnwrap(planner.notes.first)
        XCTAssertEqual(note.courseID, "105")
        note.title = "  Art supplies "
        note.details = "Remember pencils"
        planner.save(note)
        planner.toggle(note.id)
        let bytes = try JSONEncoder().encode(planner)
        var restored = try JSONDecoder().decode(DemoPlanner.self, from: bytes)
        XCTAssertEqual(restored, planner)
        XCTAssertEqual(restored.notes.count, 3)
        XCTAssertEqual(restored.notes.first?.title, "Art supplies")
        XCTAssertEqual(restored.notes.filter(\.completed).map(\.id), [note.id])
        restored.toggle(note.id)
        XCTAssertFalse(restored.notes.contains(where: \.completed))
    }

    func testAddRequiresTitleAndDate() {
        var planner = DemoPlanner(seed: [])
        var draft = DemoPlanner.Note(title: "Read", due: nil)
        planner.save(draft)
        draft.due = Date(timeIntervalSince1970: 0)
        draft.title = "  "
        planner.save(draft)
        XCTAssertTrue(planner.notes.isEmpty)
        draft.title = "Read"
        planner.save(draft)
        XCTAssertEqual(planner.notes, [draft])
    }
}
