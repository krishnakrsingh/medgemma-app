import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ModelManager {
  Future<Directory> modelsDirectory() async {
    final external = await getExternalStorageDirectory();
    final root = external ?? await getApplicationSupportDirectory();
    final directory = Directory(p.join(root.path, 'models'));
    await directory.create(recursive: true);
    return directory;
  }

  Future<File?> installedModel() async {
    final directory = await modelsDirectory();
    final candidates = <File>[];
    await for (final entity in directory.list()) {
      if (entity is File && entity.path.toLowerCase().endsWith('.litertlm')) {
        candidates.add(entity);
      }
    }
    candidates.sort((a, b) => a.path.compareTo(b.path));
    return candidates.firstOrNull;
  }
}
