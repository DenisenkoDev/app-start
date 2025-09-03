import 'package:web/web.dart' show window;

class WebLogStorage {
  void saveLogs(String logs) {
    window.localStorage.setItem('app_logs', logs);
  }

  String loadLogs() {
    return window.localStorage.getItem('app_logs') ?? '';
  }
}
