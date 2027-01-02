#if DEATH_TEST
  import IOReader
  import Testing
  import TestingUtil

  // RowComponent は型やプロトコルとしては定義していない。
  // SIMD を一つの Component として読むとき、最初の成分から最後の成分まで行をまたがない。
  struct RowComponentTests {
    @Test func simdAcrossLinesStops() async {
      await #expect(processExitsWith: .failure) {
        _ = try SolverRunner { _ = SIMD2<Int>.stdin }.run(input: "1\n2\n")
      }
    }

    @Test func simdRowsRejectLineBreakAfterSpace() async {
      await #expect(processExitsWith: .failure) {
        try SolverRunner { _ = [SIMD2<Int>].stdin(rows: 2) }.inputOnly("1 \n2\n3 4\n")
      }
    }

    @Test func simdColumnsRejectLineBreakAfterSpace() async {
      await #expect(processExitsWith: .failure) {
        try SolverRunner { _ = [SIMD2<Int>].stdin(columns: 2) }.inputOnly("1 2 3 \n4\n")
      }
    }
  }
#endif
