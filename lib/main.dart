import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:moviies_app/providers/app_provider.dart';
import 'package:provider/provider.dart';

import 'core/resources/routes_manager.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp( ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: MoviesApp()));
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({ super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: RoutesManager.splashScreen,
        themeMode: provider.themeMode,
        locale: Locale(provider.local),
        onGenerateRoute: RoutesManager.router,
        localizationsDelegates:  [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('en'), // English
          Locale('ar'), // Arabic
        ],
      ),
    );
  }
}

