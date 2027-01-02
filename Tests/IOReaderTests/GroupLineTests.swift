#if DEATH_TEST
  import IOReader
  import IOReaderExtra
  import Pack
  import TestingUtil
  import Testing

  struct GroupLineTests {

    @Test func simdRowsSucceed() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner { _ = [SIMD2<Int>].stdin(rows: 2) }.run(input: "1 2\n3 4\n")
      }
    }

    @Test func simdRowWithExtraValueStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [SIMD2<Int>].stdin(rows: 2) }.run(input: "1 2 3\n4 5\n")
      }
    }

    @Test func simdAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = SIMD2<Int>.stdin }.run(input: "1\n2\n")
      }
    }

    @Test func tupleOnOneLineSucceeds() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner { let _: (Int, Character) = stdin() }.run(input: "1 a\n")
      }
    }

    @Test func tupleAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { let _: (Int, Character) = stdin() }.run(input: "1\na\n")
      }
    }

    @Test func packGroupsByCount() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .success) {
          try SolverRunner {
            typealias Pair = Pack<Int, Int>
            precondition([Pair].stdin(groups: 0).isEmpty)
            let pairs = [Pair].stdin(groups: 3)
            precondition(pairs.count == 3)
            precondition(pairs[0].rawValue == (1, 2))
            precondition(pairs[1].rawValue == (3, 4))
            precondition(pairs[2].rawValue == (5, 6))
            precondition(Int.stdin == 7)
          }.inputOnly("1 2 3\r\n4 5 6 7\n")
        }
      }
    }

    @Test func packAcrossLinesSucceeds() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .success) {
          try SolverRunner {
            precondition(Pack<Int, Character>.stdin.rawValue == (1, "a"))
            precondition(Int.stdin == 3)
          }.inputOnly("1\na 3\n")
        }
      }
    }
  }

  struct RowGroupLineTests {
    @Test func packRowLeavesNextValueOnSameLine() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .success) {
          try SolverRunner {
            precondition(Pack<Int, Int>.stdin().rawValue == (1, 2))
            precondition(Int.stdin == 3)
          }.inputOnly("1 2 3\n")
        }
      }
    }

    @Test func packRowsRejectBreakAfterSpaces() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .failure) {
          try SolverRunner { _ = [Pack<Int, Int>].stdin(rows: 1) }.inputOnly("1 \t\r\n2\n")
        }
      }
    }

    @Test func packRowsRejectExtraGroup() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .failure) {
          try SolverRunner { _ = [Pack<Int, Int>].stdin(rows: 1) }.inputOnly("1 2 3 4\n")
        }
      }
    }

    @Test func packRowsSucceed() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .success) {
          _ = try SolverRunner { _ = [Pack<Int, Character>].stdin(rows: 2) }.run(input: "1 a\n2 b\n")
        }
      }
    }

    @Test func packRowAcrossLinesStops() async {
      if #available(macOS 14.0, *) {
        await #expect(processExitsWith: .failure) {
          _ = try SolverRunner { _ = Pack<Int, Character>.stdin() }.run(input: "1\na\n")
        }
      }
    }
  }

  // columns 個は1行に収まり、行末の空白は行の終わりとして受け入れる
  struct ColumnsLineTests {

    @Test func columnsAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [Int32].stdin(columns: 3) }.run(input: "1 2\n3\n")
      }
    }

    @Test func columnsWithTrailingSpaceSucceed() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner {
          precondition([Int32].stdin(columns: 2) == [1, 2])
          precondition(Int32.stdin == 3)
        }.run(input: "1 2 \n3\n")
      }
    }
  }

  // rows は1行に1つずつ並ぶ
  struct NumericRowsLineTests {

    @Test func rowsSucceed() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner {
          precondition([Int32].stdin(rows: 2) == [1, 2])
          precondition(Int32.stdin == 3)
        }.run(input: "1\n2\n3\n")
      }
    }

    @Test func rowsWithTwoValuesOnALineStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [Int32].stdin(rows: 2) }.run(input: "1 2\n3\n")
      }
    }

    // 具象の [Int].stdin(rows:) も同じく1行に1つずつ
    @Test func concreteIntRowsSucceed() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner {
          precondition([Int].stdin(rows: 2) == [1, 2])
          precondition(Int.stdin == 3)
        }.run(input: "1\n2\n3\n")
      }
    }

    @Test func concreteIntRowsWithTwoValuesOnALineStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [Int].stdin(rows: 2) }.run(input: "1 2\n3\n")
      }
    }
  }

  // 具象の [Int] / [String] の columns も1行に収まる
  struct ConcreteColumnsLineTests {

    @Test func concreteIntColumnsAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [Int].stdin(columns: 3) }.run(input: "1 2\n3\n")
      }
    }

    @Test func concreteStringColumnsAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [String].stdin(columns: 3) }.run(input: "a b\nc\n")
      }
    }

    @Test func concreteColumnsSucceed() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner {
          precondition([Int].stdin(columns: 2) == [1, 2])
          precondition([String].stdin(columns: 2) == ["a", "b"])
        }.run(input: "1 2\na b\n")
      }
    }

    @Test func concreteRowsColumnsAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = [[Int]].stdin(rows: 1, columns: 2) }.run(input: "1\n2\n")
      }
    }

    @Test func concreteRowsColumnsWithTrailingSpaceSucceed() async {
      await #expect(processExitsWith: .success) {
        _ = try SolverRunner {
          precondition([[Int]].stdin(rows: 2, columns: 2) == [[1, 2], [3, 4]])
          precondition([[String]].stdin(rows: 1, columns: 2) == [["a", "b"]])
        }.run(input: "1 2 \n3 4\na b \n")
      }
    }
  }
#endif
