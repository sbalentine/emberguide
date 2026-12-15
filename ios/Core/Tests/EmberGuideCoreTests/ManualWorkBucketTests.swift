import XCTest
@testable import EmberGuideCore
final class ManualWorkBucketTests: XCTestCase {
    func testContract() {
        XCTAssertNil(ManualWorkBucket.bucket(nil,now:Date(),completed:true,knownClass:true))
        XCTAssertEqual(ManualWorkBucket.bucket(Date(timeIntervalSince1970:0),now:Date(timeIntervalSince1970:0),completed:false,knownClass:true),"upcoming")
        XCTAssertEqual(ManualWorkBucket.bucket(Date(timeIntervalSince1970:0),now:Date(timeIntervalSince1970:1),completed:false,knownClass:true),"missing")
    }
    func testEdgeCase() {
    let now = Date(timeIntervalSince1970: 50)
    XCTAssertEqual(ManualWorkBucket.bucket(Date(timeIntervalSince1970: 50), now: now, completed: false, knownClass: true), "upcoming")
    XCTAssertEqual(ManualWorkBucket.bucket(Date(timeIntervalSince1970: 0), now: now, completed: true, knownClass: false), nil)
    XCTAssertNil(ManualWorkBucket.bucket(nil, now: now, completed: false, knownClass: true))
}
}
