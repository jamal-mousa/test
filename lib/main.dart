import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'bloc_observer.dart';
import 'core/cash/cash_helper_secure_storage.dart';
import 'core/cash/cash_helper_shared_perferences.dart';
import 'my_app.dart';

AndroidOptions _getAndroidOptions() =>
    const AndroidOptions(encryptedSharedPreferences: true);
final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());

void main() async {
  // Initialize the BLoC observer to monitor BLoC events.
  Bloc.observer = MyBlocObserver();
  // Ensure that Flutter bindings are initialized before running the app.
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize EasyLocalization for internationalization and localization.
  await EasyLocalization.ensureInitialized();
  // Initialize SecureHelper for secure data storage.
  await SecureHelper.init();
  // Initialize CashHelper for caching data using shared preferences.
  await CashHelper.init();
  // Run the application.
  runApp(
    EasyLocalization(
      // Specify the path to the translation files.
      path: 'assets/translation',
      // Define the supported locales for the application.
      supportedLocales: const [Locale('ar'), Locale('en')],
      // Set the fallback locale to Arabic.
      fallbackLocale: const Locale('ar'),
      // Set the initial locale based on the device's language.
      startLocale: Locale(
        WidgetsBinding.instance.platformDispatcher.locale.languageCode,
      ),
      child: const MyApp(),
    ),
  );
}
