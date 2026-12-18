/// What the size on a pack counts.
enum PackUnit {
  gram('g'),
  millilitre('ml'),
  piece('piece'),
  sheet('sheet');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static PackUnit? fromCode(String code) {
    return values.where((value) => value.code == code).firstOrNull;
  }
}
