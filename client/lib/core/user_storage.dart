import 'package:shared_preferences/shared_preferences.dart';

class UserStorage {
  // Сохранение данных по произвольному ключу
  Future<void> setValue(String key, [String? value]) async {
    if (value != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    }
  }

  // Чтение данных по произвольному ключу
  Future<String?> getValue(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  // Удаление данных по произвольному ключу
  Future<void> removeValue(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}
