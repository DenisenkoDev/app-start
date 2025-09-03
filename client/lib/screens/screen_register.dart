import 'package:client/config.dart';
import 'package:client/core/user_storage.dart';
import 'package:client/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:uuid/uuid.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  RegisterFormState createState() => RegisterFormState();
}

class RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      final localizations = AppLocalizations.of(context);
      final navigator = Navigator.of(context);
      final storage = UserStorage();
      final id = const Uuid().v4();
      final baseUrl = ConfigService().config.apiBaseUrl;
      final url = '$baseUrl/api/register';
      final data = {
        'id': id,
        'firstName': _firstNameController.text,
        'lastName': _lastNameController.text,
        'phone': _phoneController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
      };

      try {
        final response = await http.post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          scaffoldMessenger.showSnackBar(
            SnackBar(content: Text(localizations!.registrationSuccessful)),
          );

          await storage.setValue('id', id);
          await storage.setValue('first_name', _firstNameController.text);
          await storage.setValue('last_name', _lastNameController.text);
          await storage.setValue(
            'full_name',
            '${_firstNameController.text} ${_lastNameController.text}',
          );
          await storage.setValue('phone', _phoneController.text);
          await storage.setValue('email', _emailController.text);
          await storage.setValue('password', _passwordController.text);

          ConfigService().setId(id);
          ConfigService().setFirstName(_firstNameController.text);
          ConfigService().setLastName(_lastNameController.text);
          ConfigService().setFullName(
            '${_firstNameController.text} ${_lastNameController.text}',
          );
          ConfigService().setPhone(_phoneController.text);
          ConfigService().setEmail(_emailController.text);
          ConfigService().setPassword(_passwordController.text);

          navigator.pop();
        } else {
          scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Ошибка: ${response.statusCode}')),
          );
        }
      } catch (e) {
        scaffoldMessenger.showSnackBar(
          SnackBar(content: Text('Не удалось подключиться к серверу: $e')),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.register)),
      body: Center(
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    TextFormField(
                      controller: _firstNameController,
                      decoration: _inputDecoration(
                        context,
                        localizations.firstName,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizations.pleaseEnterFirstName;
                        }
                        if (value.length < 2) {
                          return localizations.firstNameTooShort;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _lastNameController,
                      decoration: _inputDecoration(
                        context,
                        localizations.lastName,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizations.pleaseEnterLastName;
                        }
                        if (value.length < 2) {
                          return localizations.lastNameTooShort;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _phoneController,
                      decoration: _inputDecoration(
                        context,
                        localizations.phoneNumber,
                      ),
                      keyboardType: TextInputType.phone,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizations.pleaseEnterPhoneNumber;
                        }
                        if (value.length < 10) {
                          return localizations.phoneNumberTooShort;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _emailController,
                      decoration: _inputDecoration(
                        context,
                        localizations.email,
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizations.pleaseEnterEmail;
                        }
                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return localizations.invalidEmail;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _passwordController,
                      decoration: _inputDecoration(
                        context,
                        localizations.password,
                      ),
                      obscureText: true,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizations.pleaseEnterPassword;
                        }
                        if (value.length < 8) {
                          return localizations.passwordTooShort;
                        }
                        if (!RegExp(
                          r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$',
                        ).hasMatch(value)) {
                          return localizations.invalidPassword;
                        }
                        return null;
                      },
                      buildCounter: (
                        context, {
                        required currentLength,
                        required isFocused,
                        maxLength,
                      }) {
                        if (!isFocused && _passwordController.text.isNotEmpty) {
                          final error =
                              _passwordController.text.length < 8
                                  ? localizations.passwordTooShort
                                  : !RegExp(
                                    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$',
                                  ).hasMatch(_passwordController.text)
                                  ? localizations.invalidPassword
                                  : null;
                          if (error != null) {
                            return Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: localizations.pleaseEnterPassword,
                                    style: TextStyle(
                                      color:
                                          Theme.of(context).colorScheme.error,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '\n$error',
                                    style: TextStyle(
                                      color:
                                          Theme.of(context).colorScheme.error,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _submitForm,
                        style: ElevatedButton.styleFrom(
                          fixedSize: const Size(200, 48),
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child:
                            _isLoading
                                ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : Text(
                                  localizations.submit,
                                  style: const TextStyle(fontSize: 16),
                                ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      filled: true,
      fillColor: Colors.grey[100],
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }
}
