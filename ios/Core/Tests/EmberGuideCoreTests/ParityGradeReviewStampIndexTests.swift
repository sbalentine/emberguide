import XCTest
@testable import EmberGuideCore
final class ParityGradeReviewStampIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeReviewStampIndex.preserve(stamps:["alpha":"A1","beta":"B1"], old:["beta":[7.0,9.0]], current:["alpha":[7.0,9.0]]), ["beta":"B1"]) }
    func testBoundary1() { XCTAssertEqual(GradeReviewStampIndex.preserve(stamps:["one":"1","two":"2"], old:["two":[3.0,4.0]], current:["two":[3.0,4.0],"three":[3.0,4.0]]), ["one":"1","two":"2"]) }
}
