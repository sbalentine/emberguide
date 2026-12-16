import XCTest
@testable import EmberGuideCore
final class ParityManualEventFieldsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualEventFields.fields(id:"42", course:"7", name:"Homework 1: Part A", due:"2024-09-01T23:59:00Z"), ["id":"manual-42","course_id":"manual-7","name":"Homework 1: Part A","due_at":"2024-09-01T23:59:00Z"]) }
    func testBoundary1() { XCTAssertEqual(ManualEventFields.fields(id:"007", course:"0", name:"", due:"2024-12-31T23:59:59Z"), ["id":"manual-007","course_id":"manual-0","name":"","due_at":"2024-12-31T23:59:59Z"]) }
}
