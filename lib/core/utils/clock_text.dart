/// [time] as minutes and seconds, such as `07:05`. An hour is `60:00`, like
/// on a kitchen timer.
String clockText(Duration time) {
  final minutes = time.inMinutes.toString().padLeft(2, '0');
  final seconds = (time.inSeconds % Duration.secondsPerMinute)
      .toString()
      .padLeft(2, '0');

  return '$minutes:$seconds';
}
