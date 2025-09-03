import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
    Locale('uk')
  ];

  /// Button text for checking the server
  ///
  /// In en, this message translates to:
  /// **'Server check'**
  String get checkServer;

  /// Delete button text
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Delete confirmation message
  ///
  /// In en, this message translates to:
  /// **'Removed!'**
  String get deleted;

  /// Label for the mail field
  ///
  /// In en, this message translates to:
  /// **'Mail'**
  String get email;

  /// error message
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// Label for name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get firstName;

  /// Name input error label
  ///
  /// In en, this message translates to:
  /// **'The name must be at least 2 characters long.'**
  String get firstNameTooShort;

  /// Main screen title
  ///
  /// In en, this message translates to:
  /// **'Home screen'**
  String get homeScreen;

  /// Email Input Error Label
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get invalidEmail;

  /// Password entry error label, insufficient capacity
  ///
  /// In en, this message translates to:
  /// **'Use uppercase letters and numbers'**
  String get invalidPassword;

  /// Label for the key field in the repository
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get key;

  /// Label for the last name field
  ///
  /// In en, this message translates to:
  /// **'Surname'**
  String get lastName;

  /// Last name input error mark
  ///
  /// In en, this message translates to:
  /// **'The last name must contain at least 2 characters.'**
  String get lastNameTooShort;

  /// Label for message field
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// Label for name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Shutdown state
  ///
  /// In en, this message translates to:
  /// **'Turned off'**
  String get off;

  /// Power on state
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// Password text
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Password entry error label
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters long'**
  String get passwordMinLength;

  /// Password entry error label, not long enough
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get passwordTooShort;

  /// Label for phone field
  ///
  /// In en, this message translates to:
  /// **'Telephone'**
  String get phone;

  /// Phone number text
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// Phone number input error label
  ///
  /// In en, this message translates to:
  /// **'The phone number must contain at least 10 digits'**
  String get phoneNumberTooShort;

  /// Email Input Field Label
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterEmail;

  /// Name input field label
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseEnterFirstName;

  /// Last name input field label
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get pleaseEnterLastName;

  /// Password input field label
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterPassword;

  /// Phone Input Field Label
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get pleaseEnterPhoneNumber;

  /// Invitation to click to check
  ///
  /// In en, this message translates to:
  /// **'Click to check'**
  String get pressToCheck;

  /// Read button text
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// User Registration Button Label
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get register;

  /// Message about successful registration
  ///
  /// In en, this message translates to:
  /// **'Registration was successful!'**
  String get registrationSuccessful;

  /// Label for number of requests
  ///
  /// In en, this message translates to:
  /// **'Number of requests'**
  String get requestCount;

  /// Time stamp for request
  ///
  /// In en, this message translates to:
  /// **'Request time'**
  String get requestTime;

  /// Save button text
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Save confirmation message
  ///
  /// In en, this message translates to:
  /// **'Saved!'**
  String get saved;

  /// Text of the button to send a request
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get sendRequest;

  /// Server check tag
  ///
  /// In en, this message translates to:
  /// **'Server check'**
  String get serverCheck;

  /// Label for displaying server response
  ///
  /// In en, this message translates to:
  /// **'Server response'**
  String get serverResponse;

  /// Server time stamp
  ///
  /// In en, this message translates to:
  /// **'Server time'**
  String get serverTime;

  /// Name of the settings section
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'Settings screen'**
  String get settingsScreen;

  /// Label for status code
  ///
  /// In en, this message translates to:
  /// **'Status code'**
  String get statusCode;

  /// Label for storage section
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// Submit form button label
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get submit;

  /// Label for theme switch button
  ///
  /// In en, this message translates to:
  /// **'Switch topic'**
  String get toggleTheme;

  /// Email Input Error Label
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get validEmailAddress;

  /// Phone Input Error Label
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid international phone number'**
  String get validInternationalPhone;

  /// Label for the value field in the repository
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get value;

  /// Message if value not found
  ///
  /// In en, this message translates to:
  /// **'Value not found.'**
  String get valueNotFound;

  /// Text displayed on the button during loading
  ///
  /// In en, this message translates to:
  /// **'Expectation'**
  String get waiting;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ru', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ru': return AppLocalizationsRu();
    case 'uk': return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
