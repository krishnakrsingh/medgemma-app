import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../data/vault_database.dart';

class SecureFileVault {
  SecureFileVault(this.database);
  final VaultDatabase database;

  Future<String?> importFile(
    File source, {
    required String mediaType,
    required String title,
  }) async {
    final bytes = await source.readAsBytes();
    final hash = sha256.convert(bytes).toString();
    final existing = (await database.timeline())
        .where((artifact) => artifact.sha256Hash == hash)
        .firstOrNull;
    if (existing != null) return null;
    final directory = await getApplicationSupportDirectory();
    final vaultDirectory = Directory(p.join(directory.path, 'media'));
    await vaultDirectory.create(recursive: true);
    final destination = File(
      p.join(vaultDirectory.path, '${const Uuid().v4()}.vault'),
    );
    final cipher = AesGcm.with256bits();
    final encrypted = await cipher.encrypt(
      bytes,
      secretKey: SecretKey(await vaultEncryptionKey()),
    );
    await destination.writeAsBytes([
      ...encrypted.nonce,
      ...encrypted.cipherText,
      ...encrypted.mac.bytes,
    ], flush: true);
    try {
      return await database.addArtifact(
        mediaType: mediaType,
        encryptedPath: destination.path,
        sha256Hash: hash,
        title: title,
      );
    } catch (_) {
      await destination.delete();
      rethrow;
    }
  }

  Future<List<int>> decryptFile(String encryptedPath) async {
    final contents = await File(encryptedPath).readAsBytes();
    const nonceLength = 12;
    const macLength = 16;
    if (contents.length < nonceLength + macLength) {
      throw const FormatException('Encrypted file is truncated.');
    }
    final nonce = contents.sublist(0, nonceLength);
    final mac = Mac(contents.sublist(contents.length - macLength));
    final box = SecretBox(
      contents.sublist(nonceLength, contents.length - macLength),
      nonce: nonce,
      mac: mac,
    );
    return (await AesGcm.with256bits().decrypt(
      box,
      secretKey: SecretKey(await vaultEncryptionKey()),
    ));
  }
}
