
import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flowva/features/onboarding2/data/model/onboarding_response.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Constants {
  final storage = FlutterSecureStorage();
// Android options for key management
  AndroidOptions _getAndroidOptions(String key) =>
      const AndroidOptions(encryptedSharedPreferences: true);

// iOS options for key management
  IOSOptions _getIOSOptions(String key) =>
      const IOSOptions(accessibility: KeychainAccessibility.first_unlock);

// Generate a strong encryption key
  Future<String> _generateSecureKey() async {
    final bytes = List<int>.generate(32, (i) => Random.secure().nextInt(256));
    return sha256.convert(bytes).toString();
  }


  Future<void> saveFacility(List<Map<String,dynamic>> facility) async {
    final encryptionKey = await _generateSecureKey();

    var v = json.encode((facility));
print('=====save======');
print(v);
print('======save=====');

    await storage.write(
        key: 'onboarding',
        value: v,
        aOptions: _getAndroidOptions(encryptionKey),
        iOptions: _getIOSOptions(encryptionKey));
  }

  Future<List<Map<String,dynamic>>> getFacility() async {
    final encryptionKey = await _generateSecureKey();
    try {
    final f=  await storage.read(
          key: 'onboarding',
          aOptions: _getAndroidOptions(encryptionKey),
          iOptions: _getIOSOptions(encryptionKey));
    print('=====json======');
    print(f);
    print('=====json======');
      final decoded = jsonDecode(f ??'{}');
    if (decoded is List) {

      return List<Map<String, dynamic>>.from(decoded);
    } else if (decoded is Map) {

      return [Map<String, dynamic>.from(decoded)];
    } else {
      // unexpected type
      return [];
    }
    } catch (e) {
      print(e);
      return [];
    }
  }

}