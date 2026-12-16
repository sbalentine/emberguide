import XCTest
@testable import EmberGuideCore
final class ParityCustomGradeIdentityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CustomGradeIdentity.fields(id:"100", day:"2026-02-28"), ["assignment_id":"custom-100","graded_at":"2026-02-28T12:00:00"]) }
    func testBoundary1() { XCTAssertEqual(CustomGradeIdentity.fields(id:"a-b", day:"2025-12-31"), ["assignment_id":"custom-a-b","graded_at":"2025-12-31T12:00:00"]) }
}
