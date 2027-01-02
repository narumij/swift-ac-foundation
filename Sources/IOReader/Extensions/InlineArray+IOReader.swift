@available(macOS 26.0, *)
extension InlineArray: IOFixedArrayConversion, Group, RowGroup where Element: Component {

  @inlinable
  public static var columns: Int { count }

  @inlinable
  public static func read(_ next: () throws -> Element) rethrows -> Self {
    try Self { _ in try next() }
  }
}
