import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'constants.dart';
import 'screens/login_screen.dart'; 
import 'bloc/auth_bloc.dart';
import 'bloc/settings/settings_bloc.dart';
import 'bloc/settings/settings_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => SettingsBloc()),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Banking App',
            
          
            themeMode: state.themeMode,
            
           
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: Colors.white,
              primaryColor: kPrimaryColor,
              cardColor: Colors.white, // رنگ کارت‌ها در حالت روشن
              textTheme: const TextTheme(
                bodyMedium: TextStyle(color: Colors.black87), // رنگ متن پیش‌فرض
              ),
              colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor, brightness: Brightness.light),
            ),

            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF121212), // پس‌زمینه تیره
              primaryColor: kPrimaryColor,
              cardColor: const Color(0xFF1E1E1E), // رنگ کارت‌ها در حالت تاریک
              textTheme: const TextTheme(
                bodyMedium: TextStyle(color: Colors.white), // رنگ متن سفید
              ),
              colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor, brightness: Brightness.dark),
            ),

            locale: state.locale,
            supportedLocales: const [
              Locale('en', ''),
              Locale('de', ''),
              Locale('fa', ''),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],

            home: const LoginScreen(),
          );
        },
      ),
    );
  }
}