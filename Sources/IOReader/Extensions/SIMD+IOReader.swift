extension SIMD where Scalar: Component {

  @inlinable
  public static var columns: Int { scalarCount }

  @inlinable
  public static func read(_ next: () throws -> Scalar) rethrows -> Self {
    var value = Self()
    for i in value.indices {
      value[i] = try next()
    }
    return value
  }

  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(
      count: columns,
      separatorPolicy: _rowComponent,
      build: Self.read)
  }
}

extension SIMD where Self: IOFixedArrayConversion & Numeric, Scalar: Component {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(
      count: columns,
      separatorPolicy: _rowComponent,
      build: Self.read)
  }
}

extension SIMD2: IOFixedArrayConversion, Component & Numeric where Scalar: Component {}
extension SIMD3: IOFixedArrayConversion, Component & Numeric where Scalar: Component {}
extension SIMD4: IOFixedArrayConversion, Component & Numeric where Scalar: Component {}
