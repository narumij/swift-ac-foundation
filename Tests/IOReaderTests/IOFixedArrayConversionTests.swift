import enum IOBase.IOReaderError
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

private struct NumericPair: IOFixedArrayConversion, IOReader.Numeric {
  let first: Int
  let second: Int
  static var columns: Int { 2 }
  static func read(_ next: () throws -> Int) rethrows -> Self {
    try Self(first: next(), second: next())
  }
}

private func readSIMD<S: SIMD>(_ type: S.Type) throws -> S where S.Scalar: Component {
  try S.read().value
}

final class IOFixedArrayConversionTests: IOReaderTestCase {
  func testNumericDefaultAndExistingCollectionEntry() throws {
    try SolverRunner {
      let values = [NumericPair].stdin(columns: 2)
      XCTAssertEqual(values.map { [$0.first, $0.second] }, [[1, 2], [3, 4]])
      XCTAssertEqual(Int.stdin, 5)
    }.inputOnly("1 2 3 4\n5\n")
  }

  func testSIMDThroughGenericProtocolEntry() throws {
    try SolverRunner {
      XCTAssertEqual(try readSIMD(SIMD2<Int>.self), SIMD2(1, 2))
      XCTAssertEqual(try readSIMD(SIMD8<Int>.self), SIMD8(3, 4, 5, 6, 7, 8, 9, 10))
      XCTAssertEqual(Int.stdin, 11)
    }.inputOnly("1 2\n3 4 5 6 7 8 9 10 11\n")
  }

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
