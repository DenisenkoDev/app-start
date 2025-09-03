import 'package:client/config.dart';
import 'package:client/core/logger.dart';
import 'package:client/core/user_storage.dart';
import 'package:client/l10n/app_localizations.dart';
import 'package:client/screens/screen_home.dart';
import 'package:client/screens/screen_register.dart';
import 'package:client/screens/screen_server.dart';
import 'package:client/screens/screen_setting.dart';
import 'package:client/screens/screen_storage.dart';
import 'package:client/theme/app_theme.dart';
import 'package:client/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final logger = AppLogger();

  try {
    await ConfigService().init();
    logger.info('Application started');
  } catch (e) {
    logger.error('Config initialization failed', e, StackTrace.current);
  }

  final storage = UserStorage();
  // await storage.setValue('user_name', 'Alex Dess');
  // await storage.setValue('user_phone', '+380995553040');
  // await storage.setValue('user_email', '20dess20@gmail.com.com');

  var savedLocale = await storage.getValue('locale');
  if (savedLocale == null) {
    savedLocale = 'uk';
    await storage.setValue('locale', 'uk');
  }

  var savedTheme = await storage.getValue('theme');
  if (savedTheme == null) {
    savedTheme = 'light';
    await UserStorage().setValue('theme', 'light');
  }

  ThemeMode initialThemeMode = ThemeMode.system;
  if (savedTheme == 'light') {
    initialThemeMode = ThemeMode.light;
  } else if (savedTheme == 'dark') {
    initialThemeMode = ThemeMode.dark;
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider()..setThemeMode(initialThemeMode),
      builder: (context, child) => MyApp(initialLocale: savedLocale),
    ),
  );
}

class MyApp extends StatefulWidget {
  final String? initialLocale;

  const MyApp({this.initialLocale, super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  late Locale _locale;
  final UserStorage _storage = UserStorage();

  @override
  void initState() {
    super.initState();
    _locale = Locale(widget.initialLocale ?? 'en');
  }

  void _changeLanguage(Locale locale) async {
    await _storage.setValue('locale', locale.languageCode);
    setState(() {
      _locale = locale;
    });
  }

  var conf = ConfigService().config;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Master Gym',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: themeProvider.themeMode,
      locale: _locale,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ru'), Locale('uk')],
      home: HomeScreen(
        onChangeLanguage: _changeLanguage,
        currentLocale: _locale,
        conf: conf,
      ),
      routes: {
        '/settings': (context) => const SettingsScreen(),
        '/server': (context) => const ServerCheckScreen(),
        '/storage': (context) => const StorageScreen(),
        '/register': (context) => const RegisterForm(),
      },
    );
  }
}
