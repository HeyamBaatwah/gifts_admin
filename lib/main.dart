import 'package:flutter/material.dart';
import 'package:gift_admin/pages/dashboard.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:gift_admin/pages/index.dart';
import 'package:gift_admin/pages/login.dart';

void main() {
  runApp(const GiftsAdminApp());
}


class GiftsAdminApp extends StatelessWidget {
  const GiftsAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const Login(),
    );
  }
}

