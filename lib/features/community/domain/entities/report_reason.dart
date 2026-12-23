/// What is wrong with something that is reported. The table `reports` has
/// the [code]s.
enum ReportReason {
  notFood('not_food'),
  offensive('offensive'),
  spam('spam'),
  stolenPhoto('stolen_photo');

  new(this.code);

  final String code;

  /// A profile doesn't have to show food.
  static List<ReportReason> get forProfiles => [
    for (final reason in values)
      if (reason != notFood) reason,
  ];
}
