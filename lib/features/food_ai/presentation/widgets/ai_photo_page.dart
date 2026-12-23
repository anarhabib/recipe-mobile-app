import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/food_ai_problem.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/food_ai/data/food_photo.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_looking.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_photo_start.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_problem_view.dart';
import 'package:mise/features/food_ai/presentation/widgets/user_photo.dart';

/// A page that takes a photo, asks the AI about it and shows the answer. The
/// plate and the fridge use it.
/// Design: `design/screens/AiPhoto.dc.html`, screens 2, 3 and 8.
class AiPhotoPage<T> extends ConsumerStatefulWidget {
  const new({
    required this.title,
    required this.hints,
    required this.lookingText,
    required this.ask,
    required this.answerBuilder,
    required this.onBack,
    this.manualLabel,
    this.onManual,
    super.key,
  });

  final Widget title;
  final List<String> hints;

  /// Under the photo while the AI looks at it.
  final String lookingText;
  final Future<Result<T>> Function(Uint8List photo) ask;

  /// `takeAnother` opens the camera again.
  final Widget Function(T answer, Uint8List photo, VoidCallback takeAnother)
  answerBuilder;
  final VoidCallback onBack;
  final String? manualLabel;
  final VoidCallback? onManual;

  @override
  ConsumerState<AiPhotoPage<T>> createState() => _AiPhotoPageState<T>();
}

class _AiPhotoPageState<T> extends ConsumerState<AiPhotoPage<T>> {
  /// Null until the first photo is taken.
  Uint8List? _photo;

  /// Null before the first photo and while the AI looks at it.
  Result<T>? _result;

  /// True while the camera is open, so a second tap waits.
  var _isBusy = false;

  Future<void> _take() async {
    if (_isBusy) return;

    _isBusy = true;
    final taken = await ref.read(foodPhotoTakerProvider)();
    _isBusy = false;
    if (!mounted) return;

    switch (taken) {
      case Ok(value: final photo?):
        await _ask(photo);
      case Ok():
        break; // The camera was closed without a photo.
      case Err():
        final texts = AppLocalizations.of(context);
        AppToast.show(
          context,
          title: texts.shareCameraTitle,
          message: texts.shareCameraText,
        );
    }
  }

  Future<void> _ask(Uint8List photo) async {
    setState(() {
      _photo = photo;
      _result = null;
    });
    final result = await widget.ask(photo);
    if (!mounted) return;

    setState(() => _result = result);
  }

  /// The same photo again, unless there was no food in it.
  void _retry(FoodAiProblem problem, Uint8List photo) {
    unawaited(problem == .notFound ? _take() : _ask(photo));
  }

  @override
  Widget build(BuildContext context) {
    final photo = _photo;

    return LightPage(
      onBack: widget.onBack,
      children: photo == null
          ? [
              AiPhotoStart(
                title: widget.title,
                hints: widget.hints,
                onTake: () => unawaited(_take()),
              ),
            ]
          : _afterPhoto(photo),
    );
  }

  List<Widget> _afterPhoto(Uint8List photo) {
    final result = _result;
    if (result case Err(:final failure)) {
      final problem = FoodAiProblem.of(failure);

      return [
        AiProblemView(
          key: ValueKey(problem),
          problem: problem,
          onRetry: () => _retry(problem, photo),
          manualLabel: widget.manualLabel,
          onManual: widget.onManual,
        ),
      ];
    }

    return [
      RiseIn(
        child: UserPhoto(photo: photo, isLow: result != null),
      ),
      if (result case Ok(:final value))
        widget.answerBuilder(value, photo, () => unawaited(_take()))
      else
        RiseIn(order: 1, child: AiLooking(text: widget.lookingText)),
    ];
  }
}
