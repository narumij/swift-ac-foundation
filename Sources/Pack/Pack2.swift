import Foundation
//import IOReader

/// 二つの値を、辞書のキーやHeapの要素にする際に用いる、ラッパーオブジェクトです
///
///
/// ```swift
/// var m: [Pack2<Int,Int>: Int] = [:]
/// m[.init(10, 100), default: 0] += 1
/// ```
///
/// ```swift
/// var heap: Heap<Pack2<Int,Int>> = []
/// heap.insert(.init(1,2))
/// ```
@frozen
public struct Pack2<T, U> {

  public typealias RawValue = (T, U)

  public var rawValue: RawValue

  @inlinable
  @inline(__always)
  public init(_ t: T, _ u: U) {
    self.rawValue = (t, u)
  }

  @inlinable
  @inline(__always)
  public init(rawValue: RawValue) {
    self.rawValue = rawValue
  }
}

extension Pack2: Equatable where T: Equatable, U: Equatable {

  @inlinable
  @inline(__always)
  public static func == (lhs: Self, rhs: Self) -> Bool {
    lhs.rawValue == rhs.rawValue
  }
}

extension Pack2: Comparable where T: Comparable, U: Comparable {

  @inlinable
  @inline(__always)
  public static func < (lhs: Self, rhs: Self) -> Bool {
    lhs.rawValue < rhs.rawValue
  }
}

extension Pack2: Hashable where T: Hashable, U: Hashable {

  @inlinable
  @inline(__always)
  public func hash(into hasher: inout Hasher) {
    hasher.combine(rawValue.0)
    hasher.combine(rawValue.1)
  }
}

extension Pack2: Sendable where T: Sendable, U: Sendable {}

extension Pack2 {

  @inlinable
  public var first: T {
    @inline(__always) _read { yield rawValue.0 }
    @inline(__always) _modify { yield &rawValue.0 }
  }

  @inlinable
  public var second: U {
    @inline(__always) _read { yield rawValue.1 }
    @inline(__always) _modify { yield &rawValue.1 }
  }
}

extension Pack2: CustomStringConvertible {
  public var description: String {
    func describe<Value>(_ value: Value) -> String {
      String(describing: value)
    }
    var values: [String] = []
    values.append(describe(rawValue.0))
    values.append(describe(rawValue.1))
    return values.joined(separator: " ")
  }
}

extension Pack2: CustomDebugStringConvertible {
  public var debugDescription: String {
    func type<Value>(_ value: Value) -> String {
      "\(Value.self)"
    }
    func describe<Value>(_ value: Value) -> String {
      String(reflecting: value)
    }
    var types: [String] = []
    types.append(type(rawValue.0))
    types.append(type(rawValue.1))

    var values: [String] = []
    values.append(describe(rawValue.0))
    values.append(describe(rawValue.1))

    return "Pack2<\(types.joined(separator: ", "))>(\(values.joined(separator: ", ")))"
  }
}
