import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';

// Условный импорт: если есть dart:js_interop (web), то подключится logger_web.dart
// иначе — logger_stub.dart
import 'logger_stub.dart' if (dart.library.js_interop) 'logger_web.dart';

class AppLogger {
  static final AppLogger _instance = AppLogger._internal();
  late final Logger _logger;

  factory AppLogger() {
    return _instance;
  }

  AppLogger._internal() {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 80,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      ),
      output: MultiOutput([ConsoleOutput(), FileOutput()]),
    );
  }

  void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  void info(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }
}

class FileOutput extends LogOutput {
  File? _file;
  bool _initialized = false;
  final WebLogStorage _webLogStorage = WebLogStorage();

  FileOutput() {
    _init();
  }

  Future<void> _init() async {
    if (kIsWeb) {
      _initialized = true; // В web инициализация файла не нужна
      return;
    }
    try {
      final directory = await getTemporaryDirectory();
      _file = File('${directory.path}/app_logs.txt');
      _initialized = true;
    } catch (e, stackTrace) {
      final consoleLogger = Logger(
        printer: PrettyPrinter(methodCount: 0),
        output: ConsoleOutput(),
      );
      consoleLogger.e(
        'Failed to initialize file output',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  void output(OutputEvent event) async {
    if (!_initialized) {
      await _init();
    }

    if (kIsWeb) {
      try {
        final oldLogs = _webLogStorage.loadLogs();
        final newLogs = '$oldLogs${event.lines.join('\n')}\n';
        _webLogStorage.saveLogs(newLogs);
      } catch (e, stackTrace) {
        final consoleLogger = Logger(
          printer: PrettyPrinter(methodCount: 0),
          output: ConsoleOutput(),
        );
        consoleLogger.e(
          'Failed to write to localStorage',
          error: e,
          stackTrace: stackTrace,
        );
      }
    } else if (_file != null) {
      try {
        for (var line in event.lines) {
          await _file!.writeAsString('$line\n', mode: FileMode.append);
        }
      } catch (e, stackTrace) {
        final consoleLogger = Logger(
          printer: PrettyPrinter(methodCount: 0),
          output: ConsoleOutput(),
        );
        consoleLogger.e(
          'Failed to write to log file',
          error: e,
          stackTrace: stackTrace,
        );
      }
    }
  }
}
