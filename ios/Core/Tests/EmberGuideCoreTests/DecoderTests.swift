import XCTest
@testable import EmberGuideCore

final class DecoderTests: XCTestCase {
    private func loadFixture() throws -> DashboardCache {
        let url = Bundle.module.url(forResource: "canvas_cache", withExtension: "json")
        let url2 = try XCTUnwrap(url, "fixture missing")
        let data = try Data(contentsOf: url2)
        return try DashboardDecoder.decode(data: data)
    }

    func testDecodesBundledFixture() throws {
        let cache = try loadFixture()
        XCTAssertFalse(cache.courses.isEmpty)
        XCTAssertFalse(cache.courseNames.isEmpty)
    }

    func testDecodesNestedCollections() throws {
        let cache = try loadFixture()
        XCTAssertEqual(cache.courses.count, 6)
        XCTAssertEqual(cache.courseNames.count, 6)
        XCTAssertEqual(cache.grades.count, 65)
        XCTAssertEqual(cache.upcoming.count, 3)
        XCTAssertEqual(cache.todo.count, 3)
        XCTAssertEqual(cache.missing.count, 0)
        XCTAssertEqual(cache.submissions.count, 3)
    }

    func testDecodesSnakeCaseFields() throws {
        let cache = try loadFixture()
        let first = try XCTUnwrap(cache.grades.first)
        XCTAssertEqual(first.assignmentId, 1001)
        XCTAssertEqual(first.score, 19.95)
        XCTAssertEqual(first.workflowState, "graded")
        XCTAssertEqual(first.missing, false)
        XCTAssertEqual(first.late, false)
        XCTAssertEqual(first.excused, false)
        XCTAssertEqual(first.assignment?.name, "Weekly Activity Log · Unit 1")
        XCTAssertEqual(first.assignment?.courseId, 106)
        XCTAssertEqual(first.assignment?.pointsPossible, 35.0)
        XCTAssertEqual(first.assignment?.htmlUrl, "https://canvas.example.test/courses/106/assignments/1001")
        XCTAssertTrue(cache.missing.isEmpty)
        XCTAssertEqual(cache.courseNames["101"], "Language Arts")
    }

    func testDecodesNestedUpcomingAndTodo() throws {
        let cache = try loadFixture()
        let firstUpcoming = try XCTUnwrap(cache.upcoming.first)
        XCTAssertEqual(firstUpcoming.id, 1131)
        XCTAssertEqual(firstUpcoming.title, "Problem Set · Unit 4")
        XCTAssertEqual(firstUpcoming.assignment?.id, 1131)
        XCTAssertEqual(firstUpcoming.assignment?.courseId, 102)
        let firstTodo = try XCTUnwrap(cache.todo.first)
        XCTAssertEqual(firstTodo.plannableType, "planner_note")
        XCTAssertEqual(firstTodo.plannable?.id, 2001)
        XCTAssertEqual(firstTodo.plannable?.title, "Pack sketchbook and colored pencils")
        XCTAssertEqual(firstTodo.plannable?.courseId, 105)
    }

    func testDecodesSubmissionsByCourse() throws {
        let cache = try loadFixture()
        let course105 = try XCTUnwrap(cache.submissions["105"])
        let submission = try XCTUnwrap(course105["1134"])
        XCTAssertEqual(submission.id, 1135)
        XCTAssertEqual(submission.assignmentId, 1134)
        XCTAssertEqual(submission.workflowState, "submitted")
        XCTAssertEqual(submission.missing, false)
        XCTAssertEqual(submission.late, false)
        XCTAssertEqual(submission.excused, false)
        XCTAssertEqual(submission.assignment?.name, "Sketchbook Check · Unit 6")
    }
}
