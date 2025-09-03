import 'package:client/api_servise.dart';
import 'package:client/config.dart';
import 'package:client/l10n/app_localizations.dart';
import 'package:client/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ServerCheckScreen extends StatefulWidget {
  const ServerCheckScreen({super.key});

  @override
  State<ServerCheckScreen> createState() => _ServerCheckScreenState();
}

class _ServerCheckScreenState extends State<ServerCheckScreen> {
  Map<String, dynamic>? _responseData;
  final String? baseUrl = ConfigService().baseUrl;

  Future<void> _loadServer() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      final apiService = ApiService();
      final path = '/api/greeting';
      final queryParams = {'name': 'Master Gym'};
      final gr = await apiService.getGreeting(path, queryParams);

      setState(() {
        _responseData = gr;
      });
    } catch (e) {
      setState(() {
        _responseData = {'error': 'Failed to load data: $e'};
      });
    }
  }

  Widget _buildResponseCard() {
    if (_responseData == null) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.serverResponse,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              if (_responseData!['error'] != null)
                _buildResponseRowError(
                  'error',
                  _responseData!['error'].toString(),
                ),

              if (_responseData!['numbers_of_requests'] != null)
                _buildResponseRow(
                  AppLocalizations.of(context)!.requestCount,
                  _responseData!['numbers_of_requests'].toString(),
                ),
              if (_responseData!['server_time'] != null)
                _buildResponseRow(
                  AppLocalizations.of(context)!.serverTime,
                  _responseData!['server_time'],
                ),

              if (_responseData!['status_code'] != null)
                _buildResponseRow(
                  AppLocalizations.of(context)!.statusCode,
                  _responseData!['status_code'].toString(),
                ),

              if (_responseData!['request_time'] != null)
                _buildResponseRow(
                  'Время запроса:',
                  _responseData!['request_time'],
                ),

              if (_responseData!['name'] != null)
                _buildResponseRow(
                  AppLocalizations.of(context)!.name,
                  _responseData!['name'],
                ),

              if (_responseData!['message'] != null)
                _buildResponseRow(
                  AppLocalizations.of(context)!.message,
                  _responseData!['message'],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResponseRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 200, // Фиксированная ширина столбца с метками
            color: Colors.blue.shade100, // Цвет фона столбца с метками
            padding: const EdgeInsets.all(8.0),
            child: Text(
              label,
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(value, style: const TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponseRowError(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 200, // Фиксированная ширина столбца с метками
            color: Colors.blue.shade100, // Цвет фона столбца с метками
            padding: const EdgeInsets.all(8.0),
            child: Text(
              label,
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                value,
                style: const TextStyle(fontSize: 16, color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool isLoading = false;

  void handleButtonPress() async {
    setState(() {
      _responseData = null;
      isLoading = true;
    });

    await Future.delayed(Duration(milliseconds: 500));
    await _loadServer();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.checkServer)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildResponseCard(),
            const SizedBox(height: 20),
            Text(
              isLoading ? '' : AppLocalizations.of(context)!.pressToCheck,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: handleButtonPress,
              style: ElevatedButton.styleFrom(
                foregroundColor:
                    Colors.white, // Цвет текста и иконки при нажатии
                backgroundColor: AppColors.getText(context), // Цвет фона кнопки
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ), // Отступы
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ), // Стиль текста
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Скругление углов
                ),
                elevation: 4, // Тень
                shadowColor: Theme.of(
                  context,
                ).shadowColor.withValues(alpha: 0.3), // Цвет тени
              ),
              child: Text(
                isLoading
                    ? AppLocalizations.of(context)!.waiting
                    : AppLocalizations.of(context)!.sendRequest,
                style: TextStyle(color: AppColors.getBackground(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
