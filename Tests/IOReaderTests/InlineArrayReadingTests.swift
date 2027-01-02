import IOReader
import TestingUtil
import XCTest

final class InlineArrayReadingTests: IOReaderTestCase {
  func testGroupAcrossLinesAndFollowingValue() throws {
    if #available(macOS 26.0, *) {
      try SolverRunner {
        let value = InlineArray<3, Int>.stdin
        XCTAssertEqual([value[0], value[1], value[2]], [1, 2, 3])
        XCTAssertEqual(Int.stdin, 4)
      }.inputOnly("1\r\n2\n3 4\n")
    }
  }

  func testRowGroupLeavesFollowingValue() throws {
    if #available(macOS 26.0, *) {
      try SolverRunner {
        let value = InlineArray<2, Int>.stdin()
        XCTAssertEqual([value[0], value[1]], [1, 2])
        XCTAssertEqual(Int.stdin, 3)
      }.inputOnly("1 \t2 3\n")
    }
  }

  func testRowsAndGroupCounts() throws {
    if #available(macOS 26.0, *) {
      try SolverRunner {
        let rows = [InlineArray<2, Int>].stdin(rows: 2)
        XCTAssertEqual(rows.map { [$0[0], $0[1]] }, [[1, 2], [3, 4]])
        let groups = [InlineArray<2, Int>].stdin(groups: 2)
        XCTAssertEqual(groups.map { [$0[0], $0[1]] }, [[5, 6], [7, 8]])
        XCTAssertEqual(Int.stdin, 9)
      }.inputOnly("1 2\r\n3 4\n5\n6 7 8 9\n")
    }
  }

  func testEmptyArrayDoesNotConsumeInput() throws {
    if #available(macOS 26.0, *) {
      try SolverRunner {
        XCTAssertEqual(try InlineArray<0, Int>.read().separator, nil)
        XCTAssertEqual(try InlineArray<0, Int>.readRow().separator, nil)
        XCTAssertEqual(Int.stdin, 9)
      }.inputOnly("9\n")
    }
  }

  func testRawReadReturnsFinalSeparator() throws {
    if #available(macOS 26.0, *) {
      try SolverRunner {
        let item = try InlineArray<2, Int>.readRow()
        XCTAssertEqual(item.separator, 32)
        XCTAssertEqual([item.value[0], item.value[1]], [1, 2])
        XCTAssertEqual(Int.stdin, 3)
      }.inputOnly("1 2 3\n")
    }
  }
}

#if DEATH_TEST
import Testing

struct InlineArrayRowBoundaryTests {
  @Test func rejectsInternalLineBreak() async {
    if #available(macOS 26.0, *) {
      await #expect(processExitsWith: .failure) {
        try SolverRunner {
          _ = InlineArray<2, Int>.stdin()
        }.inputOnly("1\n2\n")
      }
    }
  }

  @Test func rejectsLineBreakAfterWhitespace() async {
    if #available(macOS 26.0, *) {
      await #expect(processExitsWith: .failure) {
        try SolverRunner {
          _ = InlineArray<2, Int>.stdin()
        }.inputOnly("1 \t\r\n2\n")
      }
    }
  }

  @Test func rowsRejectExtraValue() async {
    if #available(macOS 26.0, *) {
      await #expect(processExitsWith: .failure) {
        try SolverRunner {
          _ = [InlineArray<2, Int>].stdin(rows: 1)
        }.inputOnly("1 2 3\n")
      }
    }
  }
}
#endif
