import XCTest
@testable import EmberGuideCore
final class ClassificationRetryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassificationRetry.canApply(enabled:true,mode:"weighted",before:["1":"A"],after:["1":"B"]),false)
        XCTAssertEqual(ClassificationRetry.canApply(enabled:true,mode:"weighted",before:[:],after:[:]),true)
        XCTAssertEqual(ClassificationRetry.canApply(enabled:false,mode:"weighted",before:[:],after:[:]),false)
    }
    func testEdgeCase() {
    XCTAssertFalse(ClassificationRetry.canApply(enabled: true, mode: "unweighted", before: ["1": "A"], after: ["1": "A"]))
}
}
