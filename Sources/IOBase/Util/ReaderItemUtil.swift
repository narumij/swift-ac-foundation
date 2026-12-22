import _FastIO

// Value-only reads consume a newline; other trailing bytes remain for the next operation.
// nil means there is no separator to restore.
@inlinable
@inline(__always)
package func consumeNewline<Value>(_ result: ReaderItem<Value>) -> Value {
  if result.separator == .CR {
    let next: UInt8? = __getchar_unlocked()
    if next != .LF {
      _ = __ungetc(next)
    }
  } else if result.separator.map(isASCIINewline) == false {
    _ = __ungetc(result.separator)
  }
  return result.value
}

/// Consumes a line ending immediately after the value. Also accepts EOF.
@inlinable
@inline(__always)
package func requireNewline<Value>(_ result: ReaderItem<Value>) throws -> Value {
  guard isNilOrAsciiNewLine(result.separator) else {
    throw IOReaderError.expectedNewline
  }
  return consumeNewline(result)
}
