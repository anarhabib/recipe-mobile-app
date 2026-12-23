import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_photo_files.g.dart';

/// The photos the user took for their own recipes, saved on the phone. They
/// are the user's own data, so nothing here is deleted for space.
///
/// Without a [_folder], when the phone can't give one and in tests, they
/// are kept only until the app closes.
class OwnPhotoFiles {
  new(this._folder);

  final Directory? _folder;
  final Map<String, Uint8List> _inMemory = {};

  File? _fileOf(String name) {
    final folder = _folder;

    return folder == null ? null : File('${folder.path}/$name');
  }

  /// The photo [name], or null when this phone doesn't have it.
  ImageProvider? imageOf(String name) {
    final file = _fileOf(name);
    if (file != null) return file.existsSync() ? FileImage(file) : null;

    final bytes = _inMemory[name];

    return bytes == null ? null : MemoryImage(bytes);
  }

  Future<Uint8List?> read(String name) async {
    final file = _fileOf(name);
    if (file == null) return _inMemory[name];

    return file.existsSync() ? await file.readAsBytes() : null;
  }

  Future<void> save(String name, Uint8List bytes) async {
    final file = _fileOf(name);
    if (file == null) {
      _inMemory[name] = bytes;
      return;
    }

    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
  }

  Future<void> delete(String name) async {
    _inMemory.remove(name);
    final file = _fileOf(name);
    if (file != null && file.existsSync()) await file.delete();
  }
}

/// `main.dart` replaces it with the folder that `bootstrap` found.
@Riverpod(keepAlive: true)
OwnPhotoFiles ownPhotoFiles(Ref ref) => OwnPhotoFiles(null);
