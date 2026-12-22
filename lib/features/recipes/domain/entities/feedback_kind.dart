/// What a user's feedback about a recipe is about.
enum FeedbackKind {
  liked('liked'),
  wrongAmount('wrong_amount'),
  unclearStep('unclear_step'),
  textMistake('text_mistake'),
  wrongPhoto('wrong_photo'),
  other('other');

  new(this.code);

  /// The code in the database.
  final String code;
}
