/// What a pack looks like in the market. The words are in the ARB files.
enum PackKind {
  pack('pack'),
  jar('jar'),
  bottle('bottle');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static PackKind? fromCode(String code) {
    return values.where((value) => value.code == code).firstOrNull;
  }
}
