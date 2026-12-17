import XCTest
@testable import EmberGuideCore
final class ParityExcludedDayReasonsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ExcludedDayReasons.labels(manual:true, label:nil, reasons:[]), ["Manual no-school override"]) }
    func testBoundary1() { XCTAssertEqual(ExcludedDayReasons.labels(manual:false, label:nil, reasons:["B","A","C","B"]), ["B","A","C"]) }
}
