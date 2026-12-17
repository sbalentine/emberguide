import XCTest
@testable import EmberGuideCore
final class ParityScheduledRecipientErrorsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduledRecipientErrors.failure(backup:[("first@bad",false)], digest:[("second@bad",false)], backupOn:true, digestOn:true), "Invalid email address: first@bad") }
    func testBoundary1() { XCTAssertEqual(ScheduledRecipientErrors.failure(backup:[("good@x.com",true)], digest:[], backupOn:false, digestOn:true), "Enter at least one digest recipient email address") }
}
