//
//  PackTests.swift
//  swift-ac-foundation
//
//  Created by narumij on 2025/06/18.
//

import Pack
import XCTest

final class PackTests: XCTestCase {

  override func setUpWithError() throws {}

  override func tearDownWithError() throws {}

  func testExample() throws {
    if #available(macOS 14.0, *) {
      let p: Pack<Int, Int, Int> = .init(1, 2, 3)
      XCTAssertEqual(p.rawValue.0, 1)
      XCTAssertEqual(p.rawValue.1, 2)
      XCTAssertEqual(p.rawValue.2, 3)
      let a: [Pack<Int>: Int] = [.init(1): 1]
      let b: [Pack<Int, Int>: Int] = [.init(1, 1): 1]
      let c: [Pack<Int, Int, Int>: Int] = [.init(1, 1, 1): 1]
      let d: [Pack<Int, Int, Int, Int>: Int] = [.init(1, 1, 1, 1): 1]
      XCTAssertEqual(a[.init(1)], 1)
      XCTAssertEqual(b[.init(1, 1)], 1)
      XCTAssertEqual(c[.init(1, 1, 1)], 1)
      XCTAssertEqual(d[.init(1, 1, 1, 1)], 1)
      _ = [Pack<Int, UInt, String, Int>: Int](dictionaryLiteral: (.init(1, 1, "", 1), 1))
    }
  }

  func testCompare() throws {

    if #available(macOS 14.0, *) {
      XCTAssertEqual((1, 1) < (1, 1), Pack(1, 1) < Pack(1, 1))
      XCTAssertEqual((1, 2) < (2, 1), Pack(1, 2) < Pack(2, 1))
      XCTAssertEqual((2, 1) < (1, 1), Pack(2, 1) < Pack(1, 1))
      XCTAssertEqual((2, 1) < (2, 1), Pack(2, 1) < Pack(2, 1))
      XCTAssertEqual((2, 2) < (2, 2), Pack(2, 2) < Pack(2, 2))
      XCTAssertEqual((1, 2) < (1, 3), Pack(1, 2) < Pack(1, 3))

      let a = [(1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (3, 3), (2, 3)].sorted(by: <)
      let b = [(1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (3, 3), (2, 3)].map(Pack.init).sorted(by: <)

      XCTAssertEqual(a.map(\.0), b.map(\.rawValue.0))
      XCTAssertEqual(a.map(\.1), b.map(\.rawValue.1))
    }
  }

  func testExample2() throws {
    let p: Pack2<Int, String> = .init(1, "2")
    XCTAssertEqual(p.rawValue.0, 1)
    XCTAssertEqual(p.rawValue.1, "2")
    XCTAssertEqual(p.first, 1)
    XCTAssertEqual(p.second, "2")
    let b: [Pack2<Int, String>: Int] = [.init(1, "1"): 1]
    XCTAssertEqual(b[.init(1, "1")], 1)
  }

  func testCompare2() throws {
    XCTAssertEqual((1, 1) < (1, 1), Pack2(1, 1) < Pack2(1, 1))
    XCTAssertEqual((1, 2) < (2, 1), Pack2(1, 2) < Pack2(2, 1))
    XCTAssertEqual((2, 1) < (1, 1), Pack2(2, 1) < Pack2(1, 1))
    XCTAssertEqual((2, 1) < (2, 1), Pack2(2, 1) < Pack2(2, 1))
    XCTAssertEqual((2, 2) < (2, 2), Pack2(2, 2) < Pack2(2, 2))
    XCTAssertEqual((1, 2) < (1, 3), Pack2(1, 2) < Pack2(1, 3))
    let a = [(1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (3, 3), (2, 3)].sorted(by: <)
    let b = [(1, 1), (1, 2), (2, 1), (1, 3), (3, 1), (3, 3), (2, 3)].map(Pack2.init).sorted(by: <)
    XCTAssertEqual(a.map(\.0), b.map(\.rawValue.0))
    XCTAssertEqual(a.map(\.1), b.map(\.rawValue.1))
  }

  func testExample3() throws {
    let p: Pack3<Int, String, UInt> = .init(1, "2", 3)
    XCTAssertEqual(p.rawValue.0, 1)
    XCTAssertEqual(p.rawValue.1, "2")
    XCTAssertEqual(p.rawValue.2, 3)
    XCTAssertEqual(p.first, 1)
    XCTAssertEqual(p.second, "2")
    XCTAssertEqual(p.third, 3)
    let b: [Pack3<Int, String, UInt>: Int] = [.init(1, "1", 3): 1]
    XCTAssertEqual(b[.init(1, "1", 3)], 1)
  }

  func testPackRawValueInitializerAndDescription() throws {
    if #available(macOS 14.0, *) {
      let p = Pack<Int, String, UInt>(rawValue: (7, "x", 9))
      XCTAssertEqual(p.rawValue.0, 7)
      XCTAssertEqual(p.rawValue.1, "x")
      XCTAssertEqual(p.rawValue.2, 9)
      XCTAssertEqual(String(describing: p), "7 x 9")
      XCTAssertEqual(String(reflecting: p), "Pack<Int, String, UInt>(7, \"x\", 9)")
    }
  }

  func testPack2Description() {
    let p = Pack2(7, "x")
    XCTAssertEqual(String(describing: p), "7 x")
    XCTAssertEqual(String(reflecting: p), "Pack2<Int, String>(7, \"x\")")
  }

  func testPack3Description() {
    let p = Pack3(7, "x", UInt(9))
    XCTAssertEqual(String(describing: p), "7 x 9")
    XCTAssertEqual(String(reflecting: p), "Pack3<Int, String, UInt>(7, \"x\", 9)")
  }

  func testPack4Description() {
    let p = Pack4(7, "x", UInt(9), 4.5)
    XCTAssertEqual(String(describing: p), "7 x 9 4.5")
    XCTAssertEqual(String(reflecting: p), "Pack4<Int, String, UInt, Double>(7, \"x\", 9, 4.5)")
  }

  func testPack2MutableAccessors() throws {
    var p = Pack2(1, "one")

    p.first = 2
    p.second = "two"

    XCTAssertEqual(p.rawValue.0, 2)
    XCTAssertEqual(p.rawValue.1, "two")
  }

  func testPack3MutableAccessors() throws {
    var p = Pack3(1, "one", UInt(1))

    p.first = 2
    p.second = "two"
    p.third = 3

    XCTAssertEqual(p.rawValue.0, 2)
    XCTAssertEqual(p.rawValue.1, "two")
    XCTAssertEqual(p.rawValue.2, 3)
  }

  func testCompare3() throws {
    XCTAssertEqual((1, 1, 3) < (1, 1, 3), Pack3(1, 1, 3) < Pack3(1, 1, 3))
    XCTAssertEqual((1, 2, 3) < (2, 1, 3), Pack3(1, 2, 3) < Pack3(2, 1, 3))
    XCTAssertEqual((2, 1, 3) < (1, 1, 3), Pack3(2, 1, 3) < Pack3(1, 1, 3))
    XCTAssertEqual((2, 1, 3) < (2, 1, 3), Pack3(2, 1, 3) < Pack3(2, 1, 3))
    XCTAssertEqual((2, 2, 3) < (2, 2, 3), Pack3(2, 2, 3) < Pack3(2, 2, 3))
    XCTAssertEqual((1, 2, 3) < (1, 3, 3), Pack3(1, 2, 3) < Pack3(1, 3, 3))
    let a = [(1, 1, 3), (1, 2, 3), (2, 1, 3), (1, 3, 3), (3, 1, 3), (3, 3, 3), (2, 3, 3)].sorted(
      by: <)
    let b = [(1, 1, 3), (1, 2, 3), (2, 1, 3), (1, 3, 3), (3, 1, 3), (3, 3, 3), (2, 3, 3)].map(
      Pack3.init
    ).sorted(by: <)
    XCTAssertEqual(a.map(\.0), b.map(\.rawValue.0))
    XCTAssertEqual(a.map(\.1), b.map(\.rawValue.1))
    XCTAssertEqual(a.map(\.2), b.map(\.rawValue.2))
  }

  func testExample4() throws {
    let p: Pack4<Int, String, UInt, Double> = .init(1, "2", 3, 4.5)
    XCTAssertEqual(p.first, 1)
    XCTAssertEqual(p.second, "2")
    XCTAssertEqual(p.third, 3)
    XCTAssertEqual(p.fourth, 4.5)
    let b: [Pack4<Int, String, UInt, Int>: Int] = [.init(1, "1", 3, 4): 1]
    XCTAssertEqual(b[.init(1, "1", 3, 4)], 1)
    XCTAssertNil(b[.init(1, "1", 3, 5)])
  }

  func testPack4MutableAccessors() throws {
    var p = Pack4(1, "one", UInt(1), 1.0)

    p.first = 2
    p.second = "two"
    p.third = 3
    p.fourth = 4.0

    XCTAssertEqual(p.rawValue.0, 2)
    XCTAssertEqual(p.rawValue.1, "two")
    XCTAssertEqual(p.rawValue.2, 3)
    XCTAssertEqual(p.rawValue.3, 4.0)
  }

  func testCompare4() throws {
    let tuples = [(1, 1, 3, 2), (1, 2, 3, 1), (2, 1, 3, 4), (1, 1, 3, 1), (3, 1, 3, 3), (2, 1, 3, 3), (2, 3, 3, 0)]
    let a = tuples.sorted(by: <)
    let b = tuples.map(Pack4.init).sorted(by: <)
    XCTAssertEqual(a.map(\.0), b.map(\.rawValue.0))
    XCTAssertEqual(a.map(\.1), b.map(\.rawValue.1))
    XCTAssertEqual(a.map(\.2), b.map(\.rawValue.2))
    XCTAssertEqual(a.map(\.3), b.map(\.rawValue.3))
  }

  func testPerformanceExample() throws {
    // This is an example of a performance test case.
    self.measure {
      // Put the code you want to measure the time of here.
    }
  }
}
