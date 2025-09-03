import 'package:client/core/user_storage.dart';
import 'package:client/l10n/app_localizations.dart';
import 'package:client/theme/app_colors.dart';
import 'package:flutter/material.dart';

class StorageScreen extends StatefulWidget {
  const StorageScreen({super.key});

  @override
  State<StorageScreen> createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  final _controller = TextEditingController();
  final _keyController = TextEditingController();
  String _value = '';

  Future<void> _setValue() async {
    await UserStorage().setValue(_keyController.text, _controller.text);
    setState(() {
      _value = AppLocalizations.of(context)!.saved;
    });
  }

  Future<void> _readValue() async {
    final value = await UserStorage().getValue(_keyController.text);
    setState(() {
      _value = value ?? AppLocalizations.of(context)!.valueNotFound;
    });
  }

  Future<void> _removeValue() async {
    await UserStorage().removeValue(_keyController.text);
    setState(() {
      _value = AppLocalizations.of(context)!.deleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.storage)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            width: 500,
            decoration: BoxDecoration(
              color: AppColors.getBackground(context), // Цвет фона
              border: Border.all(
                color: AppColors.getText(context), // Цвет границы
                width: 2.0, // Толщина границы
              ),
            ),

            padding: const EdgeInsets.all(20.0), // Корректный padding
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _keyController,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.key,
                  ),
                ),
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.value,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _setValue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, // Новый цвет фона
                      ),
                      child: Text(AppLocalizations.of(context)!.save),
                    ),
                    ElevatedButton(
                      onPressed: _readValue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          100,
                          243,
                          33,
                        ), // Новый цвет фона
                      ),
                      child: Text(AppLocalizations.of(context)!.read),
                    ),
                    ElevatedButton(
                      onPressed: _removeValue,
                      child: Text(AppLocalizations.of(context)!.delete),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(_value, style: const TextStyle(fontSize: 20)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
