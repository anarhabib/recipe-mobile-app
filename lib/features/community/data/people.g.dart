// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The public profile of the user called [handle].

@ProviderFor(authorProfile)
final authorProfileProvider = AuthorProfileFamily._();

/// The public profile of the user called [handle].

final class AuthorProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<AuthorProfile>,
          AuthorProfile,
          FutureOr<AuthorProfile>
        >
    with $FutureModifier<AuthorProfile>, $FutureProvider<AuthorProfile> {
  /// The public profile of the user called [handle].
  AuthorProfileProvider._({
    required AuthorProfileFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'authorProfileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$authorProfileHash();

  @override
  String toString() {
    return r'authorProfileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AuthorProfile> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AuthorProfile> create(Ref ref) {
    final argument = this.argument as String;
    return authorProfile(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AuthorProfileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$authorProfileHash() => r'4cae82ea8f37e06e566a56fc580a6258fda57211';

/// The public profile of the user called [handle].

final class AuthorProfileFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AuthorProfile>, String> {
  AuthorProfileFamily._()
    : super(
        retry: null,
        name: r'authorProfileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The public profile of the user called [handle].

  AuthorProfileProvider call(String handle) =>
      AuthorProfileProvider._(argument: handle, from: this);

  @override
  String toString() => r'authorProfileProvider';
}

/// One of the user's own lists of people, the newest first.

@ProviderFor(people)
final peopleProvider = PeopleFamily._();

/// One of the user's own lists of people, the newest first.

final class PeopleProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Person>>,
          List<Person>,
          FutureOr<List<Person>>
        >
    with $FutureModifier<List<Person>>, $FutureProvider<List<Person>> {
  /// One of the user's own lists of people, the newest first.
  PeopleProvider._({
    required PeopleFamily super.from,
    required PeopleList super.argument,
  }) : super(
         retry: null,
         name: r'peopleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$peopleHash();

  @override
  String toString() {
    return r'peopleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Person>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Person>> create(Ref ref) {
    final argument = this.argument as PeopleList;
    return people(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PeopleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$peopleHash() => r'09f041931a77f660c328c62b410d405113032b44';

/// One of the user's own lists of people, the newest first.

final class PeopleFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Person>>, PeopleList> {
  PeopleFamily._()
    : super(
        retry: null,
        name: r'peopleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One of the user's own lists of people, the newest first.

  PeopleProvider call(PeopleList list) =>
      PeopleProvider._(argument: list, from: this);

  @override
  String toString() => r'peopleProvider';
}

/// People whose name fits [query]. Nobody for a text that is too short.

@ProviderFor(foundPeople)
final foundPeopleProvider = FoundPeopleFamily._();

/// People whose name fits [query]. Nobody for a text that is too short.

final class FoundPeopleProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Person>>,
          List<Person>,
          FutureOr<List<Person>>
        >
    with $FutureModifier<List<Person>>, $FutureProvider<List<Person>> {
  /// People whose name fits [query]. Nobody for a text that is too short.
  FoundPeopleProvider._({
    required FoundPeopleFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'foundPeopleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$foundPeopleHash();

  @override
  String toString() {
    return r'foundPeopleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Person>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Person>> create(Ref ref) {
    final argument = this.argument as String;
    return foundPeople(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FoundPeopleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$foundPeopleHash() => r'2285c8585f1d0e51bdb90595405df64554dae6b0';

/// People whose name fits [query]. Nobody for a text that is too short.

final class FoundPeopleFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Person>>, String> {
  FoundPeopleFamily._()
    : super(
        retry: null,
        name: r'foundPeopleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// People whose name fits [query]. Nobody for a text that is too short.

  FoundPeopleProvider call(String query) =>
      FoundPeopleProvider._(argument: query, from: this);

  @override
  String toString() => r'foundPeopleProvider';
}
