#if DEATH_TEST
  import IOReader
  import Testing
  import TestingUtil

  private struct NumericWord: Word, IOReader.Numeric {
    typealias Element = Character
    let value: String

    static func read() throws -> (value: Self, separator: UInt8?) {
      let item = try String.read()
      return (Self(value: item.value), item.separator)
    }
  }

  private func readRow<T: IOReader.Numeric>(_: T.Type) -> [T] {
    [T].stdin(rows: 1)
  }

  struct ReaderBoundaryTests {
    @Test func whitespaceBeforeGroupBreak() async {
      await #expect(processExitsWith: .success) {
        for gap in [" ", "\t", "\u{b}", "\u{c}", " \t  "] {
          for newline in ["\n", "\r", "\r\n"] {
            let input = "1" + gap + newline + "2\n3\n"
            try SolverRunner {
              let pair: (Int, Int) = stdin()
              precondition(pair == (1, 2) && Int.stdin == 3)
            }.inputOnly(input)
            try SolverRunner {
              precondition([SIMD2<Int>].stdin(rows: 1) == [SIMD2(1, 2)])
              precondition(Int.stdin == 3)
            }.inputOnly(input)
            try SolverRunner {
              precondition([Int].stdin() == [1] && [Int].stdin() == [2])
              precondition(Int.stdin == 3)
            }.inputOnly(input)
          }
        }
      }
    }

    @Test func blankLineBetweenNumericRows() async {
      await #expect(processExitsWith: .success) {
        for newline in ["\n", "\r", "\r\n"] {
          try SolverRunner {
            precondition([Int].stdin(rows: 2) == [1, 2])
            precondition(Int.stdin == 3)
          }.inputOnly("1" + newline + newline + "2" + newline + "3" + newline)
        }
      }
    }

    @Test func stringRowsAndNumericWordRows() async {
      await #expect(processExitsWith: .success) {
        let input = "\na\nb\n"
        try SolverRunner {
          precondition([String].stdin(rows: 1) == [""])
          precondition(String.stdin == "a")
        }.inputOnly(input)
        try SolverRunner {
          precondition(readRow(NumericWord.self).map(\.value) == ["a"])
          precondition(String.stdin == "b")
        }.inputOnly(input)
      }
    }
  }
#endif
