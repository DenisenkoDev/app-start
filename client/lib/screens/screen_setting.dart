import 'package:client/config.dart';
import 'package:client/l10n/app_localizations.dart';
import 'package:client/theme/app_colors.dart';
import 'package:client/widgets/banner_widget.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = ConfigService().config;

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.settings)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppLocalizations.of(context)!.settingsScreen,
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 30),
            BannerWidget(
              title: 'API Base URL:',
              value: config.apiBaseUrl,
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'API Timeout, ms: ',
              value: config.apiTimeout.toString(),
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'Primary Color:',
              value: config.primaryColor,
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'Dark Mode: ',
              value:
                  config.darkMode
                      ? AppLocalizations.of(context)!.on
                      : AppLocalizations.of(context)!.off,
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'Language:',
              value: config.language,
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'id: ',
              value: config.id ?? 'not specified',
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'fullName:',
              value: config.fullName ?? 'not specified',
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'phone: ',
              value: config.phone ?? 'not specified',
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'email:',
              value: config.email ?? 'not specified',
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
            BannerWidget(
              title: 'password:',
              value: config.password ?? 'not specified',
              backgroundColor: AppColors.getText(context),
              textColor: AppColors.getBackground(context),
              width: 300,
            ),
          ],
        ),
      ),
    );
  }
}
