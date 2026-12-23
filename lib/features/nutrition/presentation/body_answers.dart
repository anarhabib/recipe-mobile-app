import 'package:flutter/widgets.dart';
import 'package:nush/features/nutrition/domain/entities/activity_level.dart';
import 'package:nush/features/nutrition/domain/entities/body_profile.dart';
import 'package:nush/features/nutrition/domain/entities/body_sex.dart';
import 'package:nush/features/nutrition/domain/entities/weight_aim.dart';

/// What is filled in on the body page so far.
///
/// Sex and activity start empty, so nobody gets goals from an answer they
/// didn't give.
class BodyAnswers extends ChangeNotifier {
  new(BodyProfile? saved)
    : _sex = saved?.sex,
      _activity = saved?.activity,
      _aim = saved?.aim ?? WeightAim.keep,
      age = TextEditingController(text: saved?.age.toString()),
      height = TextEditingController(text: _textOf(saved?.heightCm)),
      weight = TextEditingController(text: _textOf(saved?.weightKg)) {
    for (final field in _fields) {
      field.addListener(notifyListeners);
    }
  }

  final TextEditingController age;
  final TextEditingController height;
  final TextEditingController weight;

  List<TextEditingController> get _fields => [age, height, weight];

  BodySex? _sex;
  BodySex? get sex => _sex;
  set sex(BodySex? sex) {
    _sex = sex;
    notifyListeners();
  }

  ActivityLevel? _activity;
  ActivityLevel? get activity => _activity;
  set activity(ActivityLevel? activity) {
    _activity = activity;
    notifyListeners();
  }

  WeightAim _aim;
  WeightAim get aim => _aim;
  set aim(WeightAim aim) {
    _aim = aim;
    notifyListeners();
  }

  /// Null until every answer is there and possible.
  BodyProfile? get body {
    final sex = _sex;
    final activity = _activity;
    final years = int.tryParse(age.text);
    final heightCm = _numberOf(height);
    final weightKg = _numberOf(weight);
    if (sex == null || activity == null) return null;
    if (years == null || heightCm == null || weightKg == null) return null;

    final body = BodyProfile(
      sex: sex,
      age: years,
      heightCm: heightCm,
      weightKg: weightKg,
      activity: activity,
      aim: _aim,
    );

    return body.isPossible ? body : null;
  }

  @override
  void dispose() {
    for (final field in _fields) {
      field.dispose();
    }
    super.dispose();
  }

  // In Azerbaijani and Russian people type 70,5.
  static double? _numberOf(TextEditingController field) {
    return double.tryParse(field.text.replaceAll(',', '.'));
  }

  static String _textOf(double? number) {
    if (number == null) return '';

    return number == number.roundToDouble()
        ? '${number.round()}'
        : '$number'.replaceAll('.', ',');
  }
}
