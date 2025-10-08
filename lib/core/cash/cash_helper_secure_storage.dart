import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// Helper class for secure storage operations.
class SecureHelper {
  // Instance of FlutterSecureStorage.
  static FlutterSecureStorage? secureStorage;

  // Initializes the secure storage.
  static Future<void> init() async {
    // Creates a FlutterSecureStorage instance with encrypted shared preferences for Android.
    secureStorage = const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );
  }

  // Saves data to the secure storage.
  static Future<void> saveData({
    required String key,
    required String value,
  }) async {
    await secureStorage?.write(key: key, value: value);
  }

  // Retrieves data from the secure storage.
  static Future<String?>? getData({required String key}) async {
    return await secureStorage?.read(key: key);
  }

  // Removes data from the secure storage.
  static Future<void> removeData({required String key}) async {
    await secureStorage?.delete(key: key);
  }
}
