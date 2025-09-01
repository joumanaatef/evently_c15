import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event/providers/app_language_provider.dart';
import 'package:event/providers/app_theme_provider.dart';
import 'package:event/providers/event_list_provider.dart';
import 'package:event/providers/location_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/ui/home/add_event/add_event.dart';
import 'package:event/ui/home/add_event/widget/choose_location.dart';
import 'package:event/ui/home/home_screen.dart';
import 'package:event/ui/login/login_screen.dart';
import 'package:event/ui/login/register/register_screen.dart';
import 'package:event/ui/onBoarding/onBoarding_screen.dart';
import 'package:event/utils/app_routes.dart';
import 'package:event/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  //await FirebaseFirestore.instance.disableNetwork();
  runApp( MultiProvider(
      providers: [
      ChangeNotifierProvider(create:(context) => AppLanguageProvider()),
  ChangeNotifierProvider(create:(context) => AppThemeProvider()),
        ChangeNotifierProvider(create:(context) => EventListProvider()),
        ChangeNotifierProvider(create:(context) => UserProvider()),
        ChangeNotifierProvider(create:(context) =>LocationProvider()),
  ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:AppRoutes.onBoardingRouteName,
      routes:{
        AppRoutes.homeRouteName:(context)=>HomeScreen(),
        AppRoutes.loginRouteName:(context)=>LoginScreen(),
        AppRoutes.registerRouteName:(context)=>RegisterScreen(),
        AppRoutes.addEventRouteName:(context)=>AddEvent(),
        AppRoutes.chooseLocationRouteName:(context)=>ChooseLocation(),
        AppRoutes.onBoardingRouteName:(context)=>OnBoardingScreen()
      },
      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:themeProvider.appTheme,
    );
  }
}
