// ignore_for_file: unused_local_variable, unrelated_type_equality_checks, body_might_complete_normally_catch_error

// import 'package:admob_flutter/admob_flutter.da


import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/models/preferences_manager/shared.dart';
import 'package:ngoka_software/pages/home_page.dart';
import 'package:ngoka_software/splash_screen.dart';
import 'package:ngoka_software/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/preferences_manager/ProviderManager.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await PreferencesService.init();
  runApp(ChangeNotifierProvider<ThemeProvider>(
    create: (context) => ThemeProvider()..initializeTheme(),
    child: MultiProvider(
      providers: [
        // ChangeNotifierProvider(create: (create) => Shop()),
        ChangeNotifierProvider(create: (create) => ProviderManager()),
      ],
      child:
      const MyApp(),
    ),
  ),);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, provider, child) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: provider.themeData,
        title: 'Ngoka SoftWare',
        initialRoute: '/',
        routes: {
          '/': (context) => Splash(),
        },
      );
    });
  }
}
