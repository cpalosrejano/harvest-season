import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:harvest/di/di.dart';
import 'package:harvest/firebase_options.dart';
import 'package:harvest/l10n/app_localizations.dart';
import 'package:harvest/ui/core/theme/themes.dart';
import 'package:harvest/ui/home/home_screen.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //FirestoreSeeder.uploadDataset(producesDataset);

  await initializeDateFormatting();

  await initDI();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: HomeScreen(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}





