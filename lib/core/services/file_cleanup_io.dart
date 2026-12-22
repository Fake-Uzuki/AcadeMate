import 'dart:io';

Future<void> deleteSqliteFiles(String basePath) async {
  for (final suffix in const ['', '-wal', '-shm', '-journal']) {
    final file = File('$basePath$suffix');
    if (await file.exists()) {
      try {
        await file.delete();
      } catch (_) {}
    }
  }
}
