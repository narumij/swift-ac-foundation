import IOBase

// グループのコンポーネント。それ以上の意味がまだない
public protocol Component {
  static func read() throws -> (value: Self, separator: UInt8?)
}

public protocol Group {
  static func read() throws -> (value: Self, separator: UInt8?)
}

extension Group {

  @inlinable
  public static var stdin: Self {
    consumeNewline(try! read())
  }

  @inlinable
  static func groups(count: Int) -> AnyIterator<Self> {
    var count = count
    return .init {
      guard count > 0 else { return nil }
      count -= 1
      return Self.stdin
    }
  }

  @inlinable
  static func groups(rows: Int) -> AnyIterator<Self> {
    var count = rows
    return .init {
      guard count > 0 else { return nil }
      count -= 1
      let (value, separator) = try! read()
      precondition(
        isNilOrAsciiNewLine(separator),
        "each row must hold exactly one group: read \(value), next \(describeByte(separator))")
      return consumeNewline((value, separator))
    }
  }
}

public protocol Groups: ~Copyable {
  associatedtype Element: Group
  init<S>(_ sequence: S) where S: Sequence, S.Element == Element
}

extension Groups where Self: ~Copyable {
  @inlinable
  public static func stdin(groups: Int) -> Self {
    .init(Element.groups(count: groups))
  }

  @inlinable
  public static func stdin(rows: Int) -> Self {
    .init(Element.groups(rows: rows))
  }
}

extension Array: Groups where Element: Group {}
extension Set: Groups where Element: Group {}
