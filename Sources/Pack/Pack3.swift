import Foundation
//import IOReader

/// 三つの値を、辞書のキーやHeapの要素にする際に用いる、ラッパーオブジェクトです
///
///
/// ```swift
/// var m: [Pack3<Int,Int,Int>: Int] = [:]
/// m[.init(10, 100, 1000), default: 0] += 1
/// ```
///
/// ```swift
/// var heap: Heap<Pack3<Int,Int,Int>> = []
/// heap.insert(.init(1,2,3))
/// ```
@frozen
public struct Pack3<T, U, V> {

  public typealias RawValue = (T, U, V)

  public var rawValue: RawValue

  @inlinable
  @inline(__always)
  public init(_ t: T, _ u: U, _ v: V) {
    self.rawValue = (t, u, v)
  }

  @inlinable
  @inline(__always)
  public init(rawValue: RawValue) {
    self.rawValue = rawValue
  }
}

extension Pack3: Equatable where T: Equatable, U: Equatable, V: Equatable {

  @inlinable
  @inline(__always)
  public static func == (lhs: Self, rhs: Self) -> Bool {
    lhs.rawValue == rhs.rawValue
  }
}

extension Pack3: Comparable where T: Comparable, U: Comparable, V: Comparable {

  @inlinable
  @inline(__always)
  public static func < (lhs: Self, rhs: Self) -> Bool {
    lhs.rawValue < rhs.rawValue
  }
}

extension Pack3: Hashable where T: Hashable, U: Hashable, V: Hashable {

  @inlinable
  @inline(__always)
  public func hash(into hasher: inout Hasher) {
    hasher.combine(rawValue.0)
    hasher.combine(rawValue.1)
    hasher.combine(rawValue.2)
  }
}

extension Pack3: Sendable where T: Sendable, U: Sendable, V: Sendable {}

extension Pack3 {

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

  @inlinable
  public var third: V {
    @inline(__always) _read { yield rawValue.2 }
    @inline(__always) _modify { yield &rawValue.2 }
  }
}

extension Pack3: CustomStringConvertible {
  public var description: String {
    func describe<Value>(_ value: Value) -> String {
      String(describing: value)
    }
    var values: [String] = []
    values.append(describe(rawValue.0))
    values.append(describe(rawValue.1))
    values.append(describe(rawValue.2))
    return values.joined(separator: " ")
  }
}

extension Pack3: CustomDebugStringConvertible {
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
    types.append(type(rawValue.2))

    var values: [String] = []
    values.append(describe(rawValue.0))
    values.append(describe(rawValue.1))
    values.append(describe(rawValue.2))

    return "Pack3<\(types.joined(separator: ", "))>(\(values.joined(separator: ", ")))"
  }
}
