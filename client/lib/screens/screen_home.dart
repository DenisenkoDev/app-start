import 'package:client/config.dart';
import 'package:client/core/user_storage.dart';
import 'package:client/l10n/app_localizations.dart';
import 'package:client/theme/app_colors.dart';
import 'package:client/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  final void Function(Locale) onChangeLanguage;
  final Locale currentLocale;
  final ClientConfig conf;

  const HomeScreen({
    required this.onChangeLanguage,
    required this.currentLocale,
    required this.conf,
    super.key,
  });

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final fullName = ConfigService().config.fullName ?? '';

  @override
  void initState() {
    super.initState();
    if (widget.conf.id == null) {
      Future.microtask(() {
        if (mounted) {
          Navigator.pushNamed(context, '/register');
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.homeScreen),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(fullName),
          ),
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings screen or handle settings action
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.settings, size: 48),
              tooltip: AppLocalizations.of(context)!.settings,
              onPressed: () => Navigator.pushNamed(context, '/settings'),
            ),
            Text(AppLocalizations.of(context)!.settings),
            const SizedBox(height: 20),
            IconButton(
              icon: const Icon(Icons.cloud, size: 48),
              tooltip: AppLocalizations.of(context)!.checkServer,
              onPressed: () => Navigator.pushNamed(context, '/server'),
            ),
            Text(AppLocalizations.of(context)!.checkServer),
            const SizedBox(height: 20),
            IconButton(
              icon: const Icon(Icons.storage, size: 48),
              tooltip: AppLocalizations.of(context)!.storage,
              onPressed: () => Navigator.pushNamed(context, '/storage'),
            ),
            Text(AppLocalizations.of(context)!.storage),
            const SizedBox(height: 20),
            IconButton(
              icon: Icon(
                themeProvider.themeMode == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode,
                size: 48,
              ),
              tooltip: AppLocalizations.of(context)!.toggleTheme,
              onPressed: () async {
                themeProvider.toggleTheme();
                await UserStorage().setValue(
                  'theme',
                  themeProvider.themeMode == ThemeMode.light ? 'dark' : 'light',
                );
              },
            ),
            Text(AppLocalizations.of(context)!.toggleTheme),
            const SizedBox(height: 40),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 250),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DropdownButtonFormField<Locale>(
                  initialValue: widget.currentLocale,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.settings,
                    labelStyle: TextStyle(color: AppColors.getText(context)),
                    border: const OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    prefixIcon: const Icon(Icons.language),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: Locale('en'),
                      child: Text('English'),
                    ),
                    DropdownMenuItem(
                      value: Locale('ru'),
                      child: Text('Русский'),
                    ),
                    DropdownMenuItem(
                      value: Locale('uk'),
                      child: Text('Українська'),
                    ),
                  ],
                  onChanged: (Locale? newLocale) {
                    if (newLocale != null) {
                      widget.onChangeLanguage(newLocale);
                    }
                  },
                  dropdownColor: Theme.of(context).scaffoldBackgroundColor,
                  style: Theme.of(context).textTheme.bodyMedium,
                  isExpanded: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
