import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/locale_provider.dart';
import 'screens/home_shell.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      child: const ModzillaApp(),
    ),
  );
}

class ModzillaApp extends StatelessWidget {
  const ModzillaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProv = context.watch<LocaleProvider>();

    return MaterialApp(
      title: 'MODZILLA',
      debugShowCheckedModeBanner: false,
      locale: localeProv.locale,
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0F14),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF5722),
          secondary: Color(0xFF00E5FF),
          surface: Color(0xFF171A23),
        ),
        cardColor: const Color(0xFF171A23),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D0F14),
          elevation: 0,
        ),
      ),
      home: const HomeShell(),
    );
  }
}
