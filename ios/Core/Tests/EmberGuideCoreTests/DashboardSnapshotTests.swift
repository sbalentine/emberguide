import Foundation
import XCTest
@testable import EmberGuideCore

final class DashboardSnapshotTests: XCTestCase {
    private var fixtureURL: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("Resources/canvas_cache.json")
    }

    func testDecodeFixture() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        XCTAssertEqual(cache.courses.count, 6)
        XCTAssertEqual(cache.courses.first?.name, "Language Arts")
        XCTAssertEqual(cache.profile?.name, "Emberlynn")
        XCTAssertEqual(cache.grades.count, 65)
        XCTAssertEqual(cache.missing.count, 0)
        XCTAssertEqual(cache.upcoming.count, 3)
        XCTAssertEqual(cache.todo.count, 3)
    }

    func testDecodeSubmissions() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        XCTAssertEqual(cache.submissions.count, 3)
        let course105 = cache.submissions["105"]
        XCTAssertNotNil(course105)
        XCTAssertEqual(course105?.count, 1)
    }

    func testDecodeUpcoming() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        let first = cache.upcoming.first
        XCTAssertEqual(first?.id, 1131)
        XCTAssertEqual(first?.title, "Problem Set · Unit 4")
        XCTAssertNotNil(first?.assignment)
        XCTAssertEqual(first?.assignment?.courseId, 102)
    }

    func testDecodeTodo() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        let first = cache.todo.first
        XCTAssertEqual(first?.plannableType, "planner_note")
        XCTAssertEqual(first?.plannable?.id, 2001)
        XCTAssertEqual(first?.plannable?.title, "Pack sketchbook and colored pencils")
    }

    func testDecodeGrades() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        let first = cache.grades.first
        XCTAssertEqual(first?.id, 1002)
        XCTAssertEqual(first?.assignmentId, 1001)
        XCTAssertEqual(first?.score, 19.95)
        XCTAssertEqual(first?.workflowState, "graded")
        XCTAssertFalse(first?.missing ?? true)
        XCTAssertFalse(first?.late ?? true)
        XCTAssertFalse(first?.excused ?? true)
    }

    func testDecodeMissing() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        XCTAssertEqual(cache.missing.count, 0)
    }

    func testDecodeCourseNames() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        XCTAssertEqual(cache.courseNames.count, 6)
        XCTAssertEqual(cache.courseNames["101"], "Language Arts")
    }

    func testDecodeProfile() throws {
        let data = try Data(contentsOf: fixtureURL)
        let cache = try DashboardDecoder.decode(data: data)
        XCTAssertEqual(cache.profile?.id, 1)
        XCTAssertEqual(cache.profile?.name, "Emberlynn")
        XCTAssertEqual(cache.profile?.shortName, "Emberlynn")
    }
}
