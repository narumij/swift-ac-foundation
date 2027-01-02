import IOBase
import IOReader
import TestingUtil
import XCTest

private struct FixedPair: IOFixedArrayConversion, Group, RowGroup {
  let first: Int
  let second: Int
  static var columns: Int { 2 }
  static func read(_ next: () throws -> Int) rethrows -> Self {
    try Self(first: next(), second: next())
  }
}

final class IOFixedArrayConversionTests: IOReaderTestCase {
  func testCustomContainerUsesBothReadingModes() throws {
    try SolverRunner {
      let group = FixedPair.stdin
      XCTAssertEqual([group.first, group.second], [1, 2])
      let row = FixedPair.stdin()
      XCTAssertEqual([row.first, row.second], [3, 4])
      XCTAssertEqual(Int.stdin, 5)
    }.inputOnly("1\n2 3\t4 5\n")
  }

  func testComponentFailurePropagates() throws {
    try SolverRunner {
      XCTAssertThrowsError(try FixedPair.read()) { error in
        XCTAssertEqual(error as? IOReaderError, .unexpectedEOF)
      }
    }.inputOnly("1\n")
  }
}
