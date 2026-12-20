import 'package:json_annotation/json_annotation.dart';

/// What the user pays for. The names are the codes in the database.
@JsonEnum()
enum UserPlan { free, plus }
