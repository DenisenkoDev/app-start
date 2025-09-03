import 'package:client/core/user_storage.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:yaml/yaml.dart';
import 'package:flutter/services.dart' show rootBundle;

// Модель конфигурации
class ClientConfig {
  final String apiBaseUrl;
  final int apiTimeout;
  final String primaryColor;
  final bool darkMode;
  final String language;
  String? id;
  String? firstName;
  String? lastName;
  String? fullName;
  String? phone;
  String? email;
  String? password;

  ClientConfig({
    required this.apiBaseUrl,
    required this.apiTimeout,
    required this.primaryColor,
    required this.darkMode,
    required this.language,
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.phone,
    this.email,
    this.password,
  });
}

// Сервис для работы с конфигурацией
class ConfigService {
  static final ConfigService _instance = ConfigService._internal();
  late ClientConfig _config;
  String? baseUrl;
  bool _isInitialized = false;

  factory ConfigService() => _instance;

  ConfigService._internal();

  // Публичный метод для инициализации конфигурации
  Future<void> init() async {
    if (_isInitialized) return; // Предотвращаем повторную инициализацию
    await _loadConfig();
    _isInitialized = true;
  }

  // Приватный метод для загрузки конфигурации
  Future<void> _loadConfig() async {
    try {
      // Чтение файла config.yaml из assets
      final yamlString = await rootBundle.loadString(
        'config.yaml',
        cache: false,
      );
      if (yamlString.isEmpty) {
        throw Exception('Файл config.yaml пустой');
      }

      final yamlMap = loadYaml(yamlString);
      final client = yamlMap['client'];
      if (client == null) {
        throw Exception('Секция "client" не найдена в config.yaml');
      }

      // Асинхронное получение значений из UserStorage
      final id = await UserStorage().getValue('id');
      final firstName = await UserStorage().getValue('first_name');
      final lastName = await UserStorage().getValue('last_name');
      final fullName = await UserStorage().getValue('full_name');
      final phone = await UserStorage().getValue('phone');
      final email = await UserStorage().getValue('email');
      final password = await UserStorage().getValue('password');

      _config = ClientConfig(
        apiBaseUrl: client['api']['base_url'] ?? 'http://localhost:8085',
        apiTimeout: client['api']['timeout'] ?? 5000,
        primaryColor: client['theme']['primary_color'] ?? '#FF5733',
        darkMode: client['theme']['dark_mode'] ?? false,
        language: client['language'] ?? 'ru',
        id: id,
        firstName: firstName,
        lastName: lastName,
        fullName: fullName,
        phone: phone,
        email: email,
        password: password,
      );

      // Установка baseUrl с учетом платформы
      baseUrl =
          kIsWeb
              ? _config.apiBaseUrl
              : (Platform.isAndroid
                  ? _config.apiBaseUrl.replaceAll('localhost', '10.0.2.2')
                  : _config.apiBaseUrl);
    } catch (e) {
      // Fallback в случае ошибки
      final id = await UserStorage().getValue('id');
      final firstName = await UserStorage().getValue('first_name');
      final lastName = await UserStorage().getValue('last_name');
      final fullName = await UserStorage().getValue('full_name');
      final phone = await UserStorage().getValue('phone');
      final email = await UserStorage().getValue('email');
      final password = await UserStorage().getValue('password');

      _config = ClientConfig(
        apiBaseUrl: 'http://localhost:8085',
        apiTimeout: 5000,
        primaryColor: '#FF5733',
        darkMode: false,
        language: 'ru',
        id: id,
        firstName: firstName,
        lastName: lastName,
        fullName: fullName,
        phone: phone,
        email: email,
        password: password,
      );
      baseUrl =
          kIsWeb
              ? _config.apiBaseUrl
              : (Platform.isAndroid
                  ? _config.apiBaseUrl.replaceAll('localhost', '10.0.2.2')
                  : _config.apiBaseUrl);
    }
  }

  // Получение экземпляра конфигурации
  ClientConfig get config {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    return _config;
  }

  // Методы для изменения полей конфигурации
  Future<void> setId(String? id) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.id = id;
    await UserStorage().setValue('id', id);
  }

  Future<void> setFirstName(String? firstName) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.firstName = firstName;
    await UserStorage().setValue('first_name', firstName);
  }

  Future<void> setLastName(String? lastName) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.lastName = lastName;
    await UserStorage().setValue('last_name', lastName);
  }

  Future<void> setFullName(String? fullName) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.fullName = fullName;
    await UserStorage().setValue('full_name', fullName);
  }

  Future<void> setPhone(String? phone) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.phone = phone;
    await UserStorage().setValue('phone', phone);
  }

  Future<void> setEmail(String? email) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.email = email;
    await UserStorage().setValue('email', email);
  }

  Future<void> setPassword(String? password) async {
    if (!_isInitialized) {
      throw Exception(
        'ConfigService не инициализирован. Вызовите init() сначала.',
      );
    }
    _config.password = password;
    await UserStorage().setValue('password', password);
  }
}
