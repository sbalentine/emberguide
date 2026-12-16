import XCTest
@testable import EmberGuideCore
final class ParityReviewEditTransactionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewEditTransaction.update(stamps:["a":"2024-06-01T12:00:00Z"], key:"a", eligible:true, hidden:false, unchanged:true, reviewed:true, now:"2024-06-02T00:00:00Z"), ["a":"2024-06-01T12:00:00Z"]) }
    func testBoundary1() { XCTAssertEqual(ReviewEditTransaction.update(stamps:["b":"2024-06-01T12:00:00Z"], key:"b", eligible:true, hidden:false, unchanged:true, reviewed:false, now:"2024-06-02T00:00:00Z"), [:]) }
}
