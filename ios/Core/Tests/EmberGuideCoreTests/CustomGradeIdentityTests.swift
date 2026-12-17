import XCTest
@testable import EmberGuideCore
final class CustomGradeIdentityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CustomGradeIdentity.fields(id:"7",day:"2026-04-01"),["assignment_id":"custom-7","graded_at":"2026-04-01T12:00:00"])
        XCTAssertEqual(CustomGradeIdentity.fields(id:"x",day:"2025-01-03"),["assignment_id":"custom-x","graded_at":"2025-01-03T12:00:00"])
    }
    func testEdgeCase() {
        let result = CustomGradeIdentity.fields(id: "", day: "")
        XCTAssertEqual(result["assignment_id"], "custom-")
        XCTAssertEqual(result["graded_at"], "T12:00:00")
        XCTAssertEqual(result.count, 2)
    }
}
