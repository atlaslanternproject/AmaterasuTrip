import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_it.dart';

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
    Locale('it')
  ];

  /// No description provided for @accountRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Security and recovery'**
  String get accountRecoveryTitle;

  /// No description provided for @accountRecoveryStatus.
  ///
  /// In en, this message translates to:
  /// **'In development'**
  String get accountRecoveryStatus;

  /// No description provided for @accountRecoveryStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Encrypted recovery is not yet active'**
  String get accountRecoveryStatusTitle;

  /// No description provided for @accountRecoveryStatusDescription.
  ///
  /// In en, this message translates to:
  /// **'This feature is being developed. No backup of your data has been created through this screen.'**
  String get accountRecoveryStatusDescription;

  /// No description provided for @accountRecoverySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'How it will work'**
  String get accountRecoverySectionTitle;

  /// No description provided for @accountRecoveryCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal recovery code'**
  String get accountRecoveryCodeTitle;

  /// No description provided for @accountRecoveryCodeDescription.
  ///
  /// In en, this message translates to:
  /// **'You will be able to generate a recovery code and keep it somewhere safe.'**
  String get accountRecoveryCodeDescription;

  /// No description provided for @accountRecoveryStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Protected data'**
  String get accountRecoveryStorageTitle;

  /// No description provided for @accountRecoveryStorageDescription.
  ///
  /// In en, this message translates to:
  /// **'The code will help recover keys for data your account is still allowed to access.'**
  String get accountRecoveryStorageDescription;

  /// No description provided for @accountRecoveryDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'New device'**
  String get accountRecoveryDeviceTitle;

  /// No description provided for @accountRecoveryDeviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Security checks will be required before a new device can be authorised.'**
  String get accountRecoveryDeviceDescription;

  /// No description provided for @accountRecoveryNotice.
  ///
  /// In en, this message translates to:
  /// **'Password recovery and encrypted data recovery are two different processes.'**
  String get accountRecoveryNotice;

  /// No description provided for @webMediaCameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Open the camera?'**
  String get webMediaCameraTitle;

  /// No description provided for @webMediaCameraBody.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu will open the camera if supported by your browser. Otherwise, you can choose an image from your device. No photo will be used without your choice.'**
  String get webMediaCameraBody;

  /// No description provided for @webMediaGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select a photo?'**
  String get webMediaGalleryTitle;

  /// No description provided for @webMediaGalleryBody.
  ///
  /// In en, this message translates to:
  /// **'You can choose a photo from your device. Amaterasu will only use the file you select, without accessing your entire gallery.'**
  String get webMediaGalleryBody;

  /// No description provided for @webMediaContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get webMediaContinue;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBack;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to find your trips.'**
  String get authSignInSubtitle;

  /// No description provided for @authContinueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueGoogle;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Free. We only ask for a username, an email and a password.'**
  String get authRegisterSubtitle;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordHint;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Recover password'**
  String get authForgotPassword;

  /// No description provided for @authInsertEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter Email'**
  String get authInsertEmail;

  /// No description provided for @authCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get authCancel;

  /// No description provided for @authPasswordResetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent you an email to reset your password. Check your inbox and, if you can\'t find it, your Spam or Junk folder.'**
  String get authPasswordResetEmailSent;

  /// No description provided for @authContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authContinue;

  /// No description provided for @authForgotPasswordQuestion.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get authForgotPasswordQuestion;

  /// No description provided for @authStaySignedIn.
  ///
  /// In en, this message translates to:
  /// **'Stay signed in'**
  String get authStaySignedIn;

  /// No description provided for @authSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in...'**
  String get authSigningIn;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authNoAccountRegister.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get authNoAccountRegister;

  /// No description provided for @authLoginErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No traveler found with these credentials.'**
  String get authLoginErrorUserNotFound;

  /// No description provided for @authLoginErrorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'The password you entered is incorrect.'**
  String get authLoginErrorWrongPassword;

  /// No description provided for @authLoginErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'This email doesn\'t seem to be valid.'**
  String get authLoginErrorInvalidEmail;

  /// No description provided for @authLoginErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Access denied. Try again.'**
  String get authLoginErrorGeneric;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get authCreateAccount;

  /// No description provided for @authUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get authUsernameHint;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailHint;

  /// No description provided for @authConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPasswordHint;

  /// No description provided for @authRegister.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegister;

  /// No description provided for @authRegisterFillFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all required fields.'**
  String get authRegisterFillFields;

  /// No description provided for @authRegisterPasswordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match.'**
  String get authRegisterPasswordsMismatch;

  /// No description provided for @authRegisterEmailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email address.'**
  String get authRegisterEmailAlreadyInUse;

  /// No description provided for @authRegisterWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password you chose is too weak.'**
  String get authRegisterWeakPassword;

  /// No description provided for @authRegisterInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address you entered is not valid.'**
  String get authRegisterInvalidEmail;

  /// No description provided for @authRegisterGenericError.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete registration. Please try again.'**
  String get authRegisterGenericError;

  /// No description provided for @authAlreadyHaveAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authAlreadyHaveAccountSignIn;

  /// No description provided for @authGoogleSignInError.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete Google sign-in.'**
  String get authGoogleSignInError;

  /// No description provided for @authGoogleSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in with Google...'**
  String get authGoogleSigningIn;

  /// No description provided for @authRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get authRetry;

  /// No description provided for @authVerifyEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Your email address has not been verified yet. Check your inbox and, if you can\'t find the email, your Spam or Junk folder.'**
  String get authVerifyEmailNotVerified;

  /// No description provided for @authVerifyEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent. Check your inbox and, if you can\'t find it, your Spam or Junk folder.'**
  String get authVerifyEmailSent;

  /// No description provided for @authVerifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email address'**
  String get authVerifyEmailTitle;

  /// No description provided for @authVerifyEmailDescription.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification email to your address.\n\nOpen it and confirm your account before entering the Tavern.\n\nIf you don\'t find it, check your Spam or Junk folder!'**
  String get authVerifyEmailDescription;

  /// No description provided for @authVerifyEmailConfirmed.
  ///
  /// In en, this message translates to:
  /// **'I\'ve verified it'**
  String get authVerifyEmailConfirmed;

  /// No description provided for @authVerifyEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get authVerifyEmailResend;

  /// No description provided for @authVerifyCheckMail.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get authVerifyCheckMail;

  /// No description provided for @authVerifySentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a link to {email}. Open it to activate the account.'**
  String authVerifySentTo(String email);

  /// No description provided for @authVerifyHikari.
  ///
  /// In en, this message translates to:
  /// **'If you can’t find it, look in Spam or Promotions too.'**
  String get authVerifyHikari;

  /// No description provided for @authVerifyContinue.
  ///
  /// In en, this message translates to:
  /// **'I’ve verified, continue'**
  String get authVerifyContinue;

  /// No description provided for @authVerifyResendLink.
  ///
  /// In en, this message translates to:
  /// **'Send me the link again'**
  String get authVerifyResendLink;

  /// No description provided for @authVerifyWait.
  ///
  /// In en, this message translates to:
  /// **'You can ask again in {seconds} seconds.'**
  String authVerifyWait(int seconds);

  /// No description provided for @createUsernameTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Username'**
  String get createUsernameTitle;

  /// No description provided for @createUsernameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your traveler name'**
  String get createUsernameSubtitle;

  /// No description provided for @createUsernameContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get createUsernameContinue;

  /// No description provided for @createUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a username'**
  String get createUsernameRequired;

  /// No description provided for @createUsernameGoogleUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'Google user not found. Try again'**
  String get createUsernameGoogleUserNotFound;

  /// No description provided for @createUsernameAlreadyTaken.
  ///
  /// In en, this message translates to:
  /// **'This username is already in use. Choose another one.'**
  String get createUsernameAlreadyTaken;

  /// No description provided for @createUsernameAsk.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get createUsernameAsk;

  /// No description provided for @createUsernameOnlyThis.
  ///
  /// In en, this message translates to:
  /// **'Other travellers will only see this name. Never your full name.'**
  String get createUsernameOnlyThis;

  /// No description provided for @createUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get createUsernameLabel;

  /// No description provided for @createUsernameRules.
  ///
  /// In en, this message translates to:
  /// **'3 to 20 characters, letters and numbers'**
  String get createUsernameRules;

  /// No description provided for @createUsernameAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available ✓'**
  String get createUsernameAvailable;

  /// No description provided for @createUsernameTaken.
  ///
  /// In en, this message translates to:
  /// **'Already taken'**
  String get createUsernameTaken;

  /// No description provided for @createUsernameHikari.
  ///
  /// In en, this message translates to:
  /// **'Nice to meet you! I’m Hikari, I’ll travel with you.'**
  String get createUsernameHikari;

  /// No description provided for @createUsernameStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get createUsernameStart;

  /// No description provided for @commonOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get commonOr;

  /// No description provided for @commonDiscordSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Discord'**
  String get commonDiscordSignIn;

  /// No description provided for @commonGoogleSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get commonGoogleSignIn;

  /// No description provided for @settingsProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get settingsProfile;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and legal'**
  String get settingsPrivacy;

  /// No description provided for @settingsDataSync.
  ///
  /// In en, this message translates to:
  /// **'Online/offline data'**
  String get settingsDataSync;

  /// No description provided for @settingsInformation.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get settingsInformation;

  /// Name of a language displayed using the current app language.
  ///
  /// In en, this message translates to:
  /// **'{languageCode, select, it {Italian} en {English} other {Language}}'**
  String settingsLanguageName(String languageCode);

  /// No description provided for @bottomBarHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get bottomBarHome;

  /// No description provided for @bottomBarTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get bottomBarTrips;

  /// No description provided for @bottomBarSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get bottomBarSettings;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu Trip'**
  String get appName;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your account, password and data'**
  String get settingsAccountSubtitle;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the app language'**
  String get settingsLanguageSubtitle;

  /// No description provided for @settingsProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Personalize your profile'**
  String get settingsProfileSubtitle;

  /// No description provided for @settingsPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Policy, permissions, consents, export and compliance'**
  String get settingsPrivacySubtitle;

  /// No description provided for @settingsDataSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage data and synchronization'**
  String get settingsDataSyncSubtitle;

  /// No description provided for @settingsInformationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App status, credits and licenses'**
  String get settingsInformationSubtitle;

  /// No description provided for @settingsAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get settingsAccessibility;

  /// No description provided for @settingsAccessibilitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Text, font, animations'**
  String get settingsAccessibilitySubtitle;

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsGroupApp;

  /// No description provided for @settingsGroupPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and help'**
  String get settingsGroupPrivacy;

  /// No description provided for @settingsProfileAndAccount.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get settingsProfileAndAccount;

  /// No description provided for @settingsAppearanceShort.
  ///
  /// In en, this message translates to:
  /// **'Theme, text, dates and currencies'**
  String get settingsAppearanceShort;

  /// No description provided for @settingsDataOffline.
  ///
  /// In en, this message translates to:
  /// **'Data and offline'**
  String get settingsDataOffline;

  /// No description provided for @settingsDataOfflineSub.
  ///
  /// In en, this message translates to:
  /// **'Trip data and sync'**
  String get settingsDataOfflineSub;

  /// No description provided for @settingsInfoVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version} · what is new'**
  String settingsInfoVersion(String version);

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as the system'**
  String get languageSystem;

  /// No description provided for @languageNote.
  ///
  /// In en, this message translates to:
  /// **'Only the language of the texts changes. Date format and display currency are chosen in Appearance.'**
  String get languageNote;

  /// No description provided for @licensesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a library'**
  String get licensesSearch;

  /// No description provided for @licensesNone.
  ///
  /// In en, this message translates to:
  /// **'No library with this name.'**
  String get licensesNone;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'No connection.'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'What you have already opened stays readable. Changes are sent when the connection is back; expenses need the connection.'**
  String get offlineBody;

  /// No description provided for @infoHikari.
  ///
  /// In en, this message translates to:
  /// **'Hi! Here you find what is new in every version. When a new one comes out, I will show it to you.'**
  String get infoHikari;

  /// No description provided for @infoHistory.
  ///
  /// In en, this message translates to:
  /// **'Version history'**
  String get infoHistory;

  /// No description provided for @infoReplay.
  ///
  /// In en, this message translates to:
  /// **'See what is new again'**
  String get infoReplay;

  /// No description provided for @passwordWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak · use at least 10 characters'**
  String get passwordWeak;

  /// No description provided for @passwordMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium · add numbers or symbols'**
  String get passwordMedium;

  /// No description provided for @passwordStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong ✓'**
  String get passwordStrong;

  /// No description provided for @accessReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get accessReading;

  /// No description provided for @accessDyslexia.
  ///
  /// In en, this message translates to:
  /// **'Dyslexia-friendly font'**
  String get accessDyslexia;

  /// No description provided for @accessDyslexiaSub.
  ///
  /// In en, this message translates to:
  /// **'Atkinson Hyperlegible'**
  String get accessDyslexiaSub;

  /// No description provided for @accessDyslexiaSubLexend.
  ///
  /// In en, this message translates to:
  /// **'Lexend'**
  String get accessDyslexiaSubLexend;

  /// No description provided for @accessSpacing.
  ///
  /// In en, this message translates to:
  /// **'More space between lines and letters'**
  String get accessSpacing;

  /// No description provided for @accessBold.
  ///
  /// In en, this message translates to:
  /// **'Bold text'**
  String get accessBold;

  /// No description provided for @accessMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get accessMotion;

  /// No description provided for @accessReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce animations'**
  String get accessReduceMotion;

  /// No description provided for @accessReduceMotionSub.
  ///
  /// In en, this message translates to:
  /// **'Hikari still, no animations'**
  String get accessReduceMotionSub;

  /// No description provided for @accessLongToasts.
  ///
  /// In en, this message translates to:
  /// **'Longer notices'**
  String get accessLongToasts;

  /// No description provided for @accessLongToastsSub.
  ///
  /// In en, this message translates to:
  /// **'10 seconds instead of 6'**
  String get accessLongToastsSub;

  /// No description provided for @accessNote.
  ///
  /// In en, this message translates to:
  /// **'These choices apply only on this device.'**
  String get accessNote;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @accountEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get accountEmail;

  /// No description provided for @accountEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your email address'**
  String get accountEmailSubtitle;

  /// No description provided for @accountEmailCurrent.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get accountEmailCurrent;

  /// No description provided for @accountEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get accountEmailVerified;

  /// No description provided for @accountEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Email not verified'**
  String get accountEmailNotVerified;

  /// No description provided for @accountEmailVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get accountEmailVerify;

  /// No description provided for @accountEmailChange.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get accountEmailChange;

  /// No description provided for @accountEmailNew.
  ///
  /// In en, this message translates to:
  /// **'New email address'**
  String get accountEmailNew;

  /// No description provided for @accountEmailConfirmChange.
  ///
  /// In en, this message translates to:
  /// **'Confirm email change'**
  String get accountEmailConfirmChange;

  /// No description provided for @accountPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get accountPassword;

  /// No description provided for @accountPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your password'**
  String get accountPasswordSubtitle;

  /// No description provided for @accountPasswordChange.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accountPasswordChange;

  /// No description provided for @accountPasswordRecover.
  ///
  /// In en, this message translates to:
  /// **'Recover password'**
  String get accountPasswordRecover;

  /// No description provided for @accountLinkedAccounts.
  ///
  /// In en, this message translates to:
  /// **'Linked accounts'**
  String get accountLinkedAccounts;

  /// No description provided for @accountLinkedAccountsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your linked accounts'**
  String get accountLinkedAccountsSubtitle;

  /// No description provided for @accountGoogleManaged.
  ///
  /// In en, this message translates to:
  /// **'You sign in with Google: change it in your Google account'**
  String get accountGoogleManaged;

  /// No description provided for @accountSignInWith.
  ///
  /// In en, this message translates to:
  /// **'You sign in with: {ways}'**
  String accountSignInWith(String ways);

  /// No description provided for @accountWayPassword.
  ///
  /// In en, this message translates to:
  /// **'email and password'**
  String get accountWayPassword;

  /// No description provided for @accountWayGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get accountWayGoogle;

  /// No description provided for @accountSession.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get accountSession;

  /// No description provided for @accountSessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage access to your account'**
  String get accountSessionSubtitle;

  /// No description provided for @accountDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDelete;

  /// No description provided for @accountDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account is permanent and will remove the associated data.'**
  String get accountDeleteDescription;

  /// No description provided for @accountLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountLogout;

  /// No description provided for @accountEmailCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get accountEmailCurrentPassword;

  /// No description provided for @accountEmailVerificationSent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent. Also check your Spam or Junk folder.'**
  String get accountEmailVerificationSent;

  /// No description provided for @accountEmailVerifiedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your email address is verified.'**
  String get accountEmailVerifiedDescription;

  /// No description provided for @accountEmailChangeDescription.
  ///
  /// In en, this message translates to:
  /// **'Change the email address associated with your account.'**
  String get accountEmailChangeDescription;

  /// No description provided for @accountEmailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Email address unavailable'**
  String get accountEmailUnavailable;

  /// No description provided for @accountEmailErrorInvalidPassword.
  ///
  /// In en, this message translates to:
  /// **'The current password is incorrect.'**
  String get accountEmailErrorInvalidPassword;

  /// No description provided for @accountEmailErrorAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'This email address is already associated with an account.'**
  String get accountEmailErrorAlreadyInUse;

  /// No description provided for @accountEmailErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get accountEmailErrorInvalidEmail;

  /// No description provided for @accountEmailErrorRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'For security reasons, please sign in again and try again.'**
  String get accountEmailErrorRecentLogin;

  /// No description provided for @accountEmailErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests have been made. Please try again later.'**
  String get accountEmailErrorTooManyRequests;

  /// No description provided for @accountEmailErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'The account could not be found.'**
  String get accountEmailErrorUserNotFound;

  /// No description provided for @accountEmailErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'The operation could not be completed.'**
  String get accountEmailErrorGeneric;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @accountEmailChangeLogoutWarning.
  ///
  /// In en, this message translates to:
  /// **'After changing your email address, you will be signed out for security reasons. You will need to sign in again with your new email address.'**
  String get accountEmailChangeLogoutWarning;

  /// No description provided for @accountEmailChangeContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get accountEmailChangeContinue;

  /// No description provided for @accountLogoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out of Amaterasu Trip?'**
  String get accountLogoutTitle;

  /// No description provided for @accountLogoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Your session will be closed on this device.'**
  String get accountLogoutDescription;

  /// No description provided for @accountLogoutStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get accountLogoutStay;

  /// No description provided for @accountLogoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get accountLogoutConfirm;

  /// No description provided for @accountPasswordChangeDescription.
  ///
  /// In en, this message translates to:
  /// **'Change the password associated with your account'**
  String get accountPasswordChangeDescription;

  /// No description provided for @accountPasswordRecoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send an email to reset your password'**
  String get accountPasswordRecoverSubtitle;

  /// No description provided for @accountPasswordCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get accountPasswordCurrent;

  /// No description provided for @accountPasswordNew.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get accountPasswordNew;

  /// No description provided for @accountPasswordConfirmNew.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get accountPasswordConfirmNew;

  /// No description provided for @accountPasswordConfirmChange.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accountPasswordConfirmChange;

  /// No description provided for @accountPasswordChanging.
  ///
  /// In en, this message translates to:
  /// **'Changing...'**
  String get accountPasswordChanging;

  /// No description provided for @accountPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully.'**
  String get accountPasswordChanged;

  /// No description provided for @accountPasswordSendReset.
  ///
  /// In en, this message translates to:
  /// **'Send email'**
  String get accountPasswordSendReset;

  /// No description provided for @accountPasswordRecoverDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a password reset email to {email}.'**
  String accountPasswordRecoverDescription(String email);

  /// No description provided for @accountPasswordResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password recovery email sent. Check your inbox and also your Spam or Junk folder.'**
  String get accountPasswordResetSent;

  /// No description provided for @accountPasswordManagedByProvider.
  ///
  /// In en, this message translates to:
  /// **'This account does not use an Amaterasu Trip password. Your password is managed by the provider you used to sign in.'**
  String get accountPasswordManagedByProvider;

  /// No description provided for @accountPasswordErrorEmptyFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields.'**
  String get accountPasswordErrorEmptyFields;

  /// No description provided for @accountPasswordErrorWeak.
  ///
  /// In en, this message translates to:
  /// **'The new password must be at least 6 characters long.'**
  String get accountPasswordErrorWeak;

  /// No description provided for @accountPasswordErrorMismatch.
  ///
  /// In en, this message translates to:
  /// **'The new passwords do not match.'**
  String get accountPasswordErrorMismatch;

  /// No description provided for @accountPasswordErrorSamePassword.
  ///
  /// In en, this message translates to:
  /// **'The new password must be different from your current password.'**
  String get accountPasswordErrorSamePassword;

  /// No description provided for @accountPasswordErrorWrongCurrent.
  ///
  /// In en, this message translates to:
  /// **'The current password is incorrect.'**
  String get accountPasswordErrorWrongCurrent;

  /// No description provided for @accountPasswordErrorRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'For security reasons, please sign in again and try again.'**
  String get accountPasswordErrorRecentLogin;

  /// No description provided for @accountPasswordErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests have been made. Please try again later.'**
  String get accountPasswordErrorTooManyRequests;

  /// No description provided for @accountPasswordErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'The account could not be found.'**
  String get accountPasswordErrorUserNotFound;

  /// No description provided for @accountPasswordErrorNoEmail.
  ///
  /// In en, this message translates to:
  /// **'No email address is available for this account.'**
  String get accountPasswordErrorNoEmail;

  /// No description provided for @accountPasswordErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'The operation could not be completed.'**
  String get accountPasswordErrorGeneric;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your Amaterasu account.'**
  String get accountDeleteIntro;

  /// No description provided for @accountDeleteWarning.
  ///
  /// In en, this message translates to:
  /// **'This action is irreversible. The data associated with your account will be removed and cannot be recovered.'**
  String get accountDeleteWarning;

  /// No description provided for @accountDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteButton;

  /// No description provided for @accountDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteDialogTitle;

  /// No description provided for @accountDeleteDialogIntro.
  ///
  /// In en, this message translates to:
  /// **'You are about to permanently delete your Amaterasu account.'**
  String get accountDeleteDialogIntro;

  /// No description provided for @accountDeleteDialogData.
  ///
  /// In en, this message translates to:
  /// **'Your account\'s personal data will be deleted and, in the trips where you are a traveller, your notes, personal checklists and private budget; shared expenses stay with your name.'**
  String get accountDeleteDialogData;

  /// No description provided for @accountDeleteDialogIrreversible.
  ///
  /// In en, this message translates to:
  /// **'This action is irreversible and deleted data cannot be recovered.'**
  String get accountDeleteDialogIrreversible;

  /// No description provided for @accountDeleteDialogConfirmation.
  ///
  /// In en, this message translates to:
  /// **'I understand that the deletion is permanent.'**
  String get accountDeleteDialogConfirmation;

  /// No description provided for @accountDeleteTypeWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get accountDeleteTypeWord;

  /// No description provided for @accountDeleteTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String accountDeleteTypeLabel(String word);

  /// No description provided for @accountDeleteLoading.
  ///
  /// In en, this message translates to:
  /// **'Deleting account...'**
  String get accountDeleteLoading;

  /// No description provided for @accountDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get accountDeleteCancel;

  /// No description provided for @accountDeleteConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get accountDeleteConfirmButton;

  /// No description provided for @accountDeleteReauthenticationTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your identity'**
  String get accountDeleteReauthenticationTitle;

  /// No description provided for @accountDeleteReauthenticationPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'To continue deleting your account, enter your current password.'**
  String get accountDeleteReauthenticationPasswordDescription;

  /// No description provided for @accountDeleteReauthenticationPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get accountDeleteReauthenticationPasswordLabel;

  /// No description provided for @accountDeleteReauthenticationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get accountDeleteReauthenticationConfirm;

  /// No description provided for @accountDeleteReauthenticationWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'The password you entered is incorrect.'**
  String get accountDeleteReauthenticationWrongPassword;

  /// No description provided for @accountDeleteReauthenticationCancelled.
  ///
  /// In en, this message translates to:
  /// **'Identity verification was cancelled.'**
  String get accountDeleteReauthenticationCancelled;

  /// No description provided for @accountDeleteReauthenticationGoogleMismatch.
  ///
  /// In en, this message translates to:
  /// **'You must use the same Google account linked to Amaterasu.'**
  String get accountDeleteReauthenticationGoogleMismatch;

  /// No description provided for @accountDeleteReauthenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not verify your identity. Please try again.'**
  String get accountDeleteReauthenticationFailed;

  /// No description provided for @accountDeleteReauthenticationUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not yet supported for identity verification.'**
  String get accountDeleteReauthenticationUnsupported;

  /// No description provided for @accountDeleteError.
  ///
  /// In en, this message translates to:
  /// **'We could not complete the account deletion. No further data will be deleted. Please try again.'**
  String get accountDeleteError;

  /// No description provided for @accountDeleteBlockedByTrips.
  ///
  /// In en, this message translates to:
  /// **'Before deleting your account, delete the trips you organise. You will leave the other trips automatically.'**
  String get accountDeleteBlockedByTrips;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy and legal'**
  String get privacyTitle;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Learn how Amaterasu manages your data, app permissions and privacy choices.'**
  String get privacyIntro;

  /// No description provided for @privacyGroupConsents.
  ///
  /// In en, this message translates to:
  /// **'Consents and permissions'**
  String get privacyGroupConsents;

  /// No description provided for @privacyGroupData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get privacyGroupData;

  /// No description provided for @privacyGroupRules.
  ///
  /// In en, this message translates to:
  /// **'Rules and policy'**
  String get privacyGroupRules;

  /// No description provided for @privacyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyDataTitle;

  /// No description provided for @privacyDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learn what data Amaterasu uses and how it is managed.'**
  String get privacyDataSubtitle;

  /// No description provided for @privacyPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get privacyPermissionsTitle;

  /// No description provided for @privacyPermissionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Information about permissions the app may request.'**
  String get privacyPermissionsSubtitle;

  /// No description provided for @privacyConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Consent'**
  String get privacyConsentTitle;

  /// No description provided for @privacyConsentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learn how consent and optional features are managed.'**
  String get privacyConsentSubtitle;

  /// No description provided for @privacyExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Data export'**
  String get privacyExportTitle;

  /// No description provided for @privacyExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Download a copy of your data in a file.'**
  String get privacyExportSubtitle;

  /// No description provided for @privacyPermissionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu is a website: it asks the browser for a permission only when you use the feature that needs it, never on opening.'**
  String get privacyPermissionsIntro;

  /// No description provided for @privacyPermissionsNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get privacyPermissionsNotificationsTitle;

  /// No description provided for @privacyPermissionsNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu does not send notifications today and does not ask for permission to do so.'**
  String get privacyPermissionsNotificationsBody;

  /// No description provided for @privacyPermissionsMediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos and media'**
  String get privacyPermissionsMediaTitle;

  /// No description provided for @privacyPermissionsMediaBody.
  ///
  /// In en, this message translates to:
  /// **'You choose photos and documents from your device. They go to your Google Drive, in the trip folder, with the Google drive.file permission: the app only sees files it created or that you picked, not the rest of your Drive.'**
  String get privacyPermissionsMediaBody;

  /// No description provided for @privacyPermissionsLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get privacyPermissionsLocationTitle;

  /// No description provided for @privacyPermissionsLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Location is used only when you tap \"Near me\" in the Map: the browser asks for permission, the position is used to show nearby places and is not saved.'**
  String get privacyPermissionsLocationBody;

  /// No description provided for @privacyConsentIntro.
  ///
  /// In en, this message translates to:
  /// **'Features required for account operation do not involve marketing consent. Any optional feature requiring specific consent will be presented separately.'**
  String get privacyConsentIntro;

  /// No description provided for @privacyConsentRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Required services'**
  String get privacyConsentRequiredTitle;

  /// No description provided for @privacyConsentRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Authentication and account management use the data required to provide the service requested by the user.'**
  String get privacyConsentRequiredBody;

  /// No description provided for @privacyConsentOptionalTitle.
  ///
  /// In en, this message translates to:
  /// **'Optional consent'**
  String get privacyConsentOptionalTitle;

  /// No description provided for @privacyConsentOptionalBody.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu does not currently use consent for personalised advertising, marketing or the sale of personal data.'**
  String get privacyConsentOptionalBody;

  /// No description provided for @privacyConsentFutureTitle.
  ///
  /// In en, this message translates to:
  /// **'Future features'**
  String get privacyConsentFutureTitle;

  /// No description provided for @privacyConsentFutureBody.
  ///
  /// In en, this message translates to:
  /// **'If services requiring optional consent are introduced in the future, you will be able to accept or refuse them separately without affecting consent choices already made.'**
  String get privacyConsentFutureBody;

  /// No description provided for @privacyExportHeading.
  ///
  /// In en, this message translates to:
  /// **'A copy of your data'**
  String get privacyExportHeading;

  /// No description provided for @privacyExportBody.
  ///
  /// In en, this message translates to:
  /// **'The file (JSON format) contains your profile, your reports and, for every trip you are part of, the data you see in the app: sections, shared notes and checklists plus your private ones, the expenses you take part in, your private expenses and budget. It is created in the browser and goes through no server: keep it as a backup.'**
  String get privacyExportBody;

  /// No description provided for @profileUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get profileUsername;

  /// No description provided for @profileFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get profileFullName;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmail;

  /// No description provided for @profileBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get profileBio;

  /// No description provided for @profileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEditTitle;

  /// No description provided for @profileFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get profileFirstName;

  /// No description provided for @profileLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get profileLastName;

  /// No description provided for @profileBioHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us something about yourself'**
  String get profileBioHint;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSave;

  /// No description provided for @profileSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileSaveSuccess;

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'The profile could not be updated.'**
  String get profileSaveError;

  /// No description provided for @profileBioTooLong.
  ///
  /// In en, this message translates to:
  /// **'Your bio can contain up to 200 characters.'**
  String get profileBioTooLong;

  /// No description provided for @unsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave without saving?'**
  String get unsavedChangesTitle;

  /// No description provided for @unsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes.'**
  String get unsavedChangesMessage;

  /// No description provided for @unsavedChangesDiscard.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving'**
  String get unsavedChangesDiscard;

  /// No description provided for @unsavedChangesSaveAndExit.
  ///
  /// In en, this message translates to:
  /// **'Save and leave'**
  String get unsavedChangesSaveAndExit;

  /// No description provided for @unsavedChangesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get unsavedChangesCancel;

  /// No description provided for @profileChangeUsername.
  ///
  /// In en, this message translates to:
  /// **'Change username'**
  String get profileChangeUsername;

  /// No description provided for @profileNewUsername.
  ///
  /// In en, this message translates to:
  /// **'New username'**
  String get profileNewUsername;

  /// No description provided for @profileUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a username.'**
  String get profileUsernameRequired;

  /// No description provided for @profileUsernameAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'This username is already in use.'**
  String get profileUsernameAlreadyInUse;

  /// No description provided for @profileUsernameChangeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Username updated.'**
  String get profileUsernameChangeSuccess;

  /// No description provided for @profileUsernameChangeError.
  ///
  /// In en, this message translates to:
  /// **'The username could not be updated.'**
  String get profileUsernameChangeError;

  /// No description provided for @profileUsernameConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm change'**
  String get profileUsernameConfirm;

  /// No description provided for @profileUsernameChanging.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get profileUsernameChanging;

  /// No description provided for @profileEmailReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Your email address can be changed from the Account section.'**
  String get profileEmailReadOnly;

  /// No description provided for @profilePhotoCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get profilePhotoCamera;

  /// No description provided for @profilePhotoGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get profilePhotoGallery;

  /// No description provided for @profilePhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get profilePhotoRemove;

  /// No description provided for @profilePhotoPickerError.
  ///
  /// In en, this message translates to:
  /// **'The photo could not be selected.'**
  String get profilePhotoPickerError;

  /// No description provided for @profilePhotoRemoveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to remove profile photo.'**
  String get profilePhotoRemoveError;

  /// No description provided for @informationApp.
  ///
  /// In en, this message translates to:
  /// **'App status'**
  String get informationApp;

  /// No description provided for @informationAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Version with what\'s new and build'**
  String get informationAppSubtitle;

  /// No description provided for @informationCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits and licenses'**
  String get informationCredits;

  /// No description provided for @informationCreditsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who develops it, technologies and open source licenses'**
  String get informationCreditsSubtitle;

  /// No description provided for @informationAppName.
  ///
  /// In en, this message translates to:
  /// **'Application name'**
  String get informationAppName;

  /// No description provided for @informationVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get informationVersion;

  /// No description provided for @informationBuild.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get informationBuild;

  /// No description provided for @informationOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get informationOpenSourceLicenses;

  /// No description provided for @informationOpenSourceLicensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View licences for the software used'**
  String get informationOpenSourceLicensesSubtitle;

  /// No description provided for @informationCreditsDevelopedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed by'**
  String get informationCreditsDevelopedBy;

  /// No description provided for @informationCreditsTeam.
  ///
  /// In en, this message translates to:
  /// **'Atlas Lantern Team'**
  String get informationCreditsTeam;

  /// No description provided for @informationCreditsTechnologies.
  ///
  /// In en, this message translates to:
  /// **'Technologies and services'**
  String get informationCreditsTechnologies;

  /// No description provided for @informationCreditsTechnologiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Technologies and services used by Amaterasu Trip'**
  String get informationCreditsTechnologiesSubtitle;

  /// No description provided for @dataSyncSection.
  ///
  /// In en, this message translates to:
  /// **'Synchronisation'**
  String get dataSyncSection;

  /// No description provided for @dataSyncSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage data synchronisation'**
  String get dataSyncSectionSubtitle;

  /// No description provided for @dataStorageSection.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get dataStorageSection;

  /// No description provided for @dataStorageSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage offline data and storage usage'**
  String get dataStorageSectionSubtitle;

  /// No description provided for @dataConnectionSection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get dataConnectionSection;

  /// No description provided for @dataConnectionSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage how Amaterasu Trip uses your connection'**
  String get dataConnectionSectionSubtitle;

  /// No description provided for @dataSyncEnabled.
  ///
  /// In en, this message translates to:
  /// **'Data synchronisation'**
  String get dataSyncEnabled;

  /// No description provided for @dataSyncEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow data to synchronise when you are online'**
  String get dataSyncEnabledSubtitle;

  /// No description provided for @dataSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get dataSyncNow;

  /// No description provided for @dataSyncNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manually synchronise pending data'**
  String get dataSyncNowSubtitle;

  /// No description provided for @dataSyncLast.
  ///
  /// In en, this message translates to:
  /// **'Last synchronisation'**
  String get dataSyncLast;

  /// No description provided for @dataSyncNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get dataSyncNever;

  /// No description provided for @dataSyncStatus.
  ///
  /// In en, this message translates to:
  /// **'Synchronisation status'**
  String get dataSyncStatus;

  /// No description provided for @dataSyncStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not yet available'**
  String get dataSyncStatusUnavailable;

  /// No description provided for @dataOfflineAvailable.
  ///
  /// In en, this message translates to:
  /// **'Offline data'**
  String get dataOfflineAvailable;

  /// No description provided for @dataOfflineAvailableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View content saved on this device'**
  String get dataOfflineAvailableSubtitle;

  /// No description provided for @dataStorageUsed.
  ///
  /// In en, this message translates to:
  /// **'Storage used'**
  String get dataStorageUsed;

  /// No description provided for @dataStorageUsedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No offline data available'**
  String get dataStorageUsedUnavailable;

  /// No description provided for @dataManageOffline.
  ///
  /// In en, this message translates to:
  /// **'Manage offline data'**
  String get dataManageOffline;

  /// No description provided for @dataManageOfflineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage content available without an internet connection'**
  String get dataManageOfflineSubtitle;

  /// No description provided for @dataClearOffline.
  ///
  /// In en, this message translates to:
  /// **'Clear offline data'**
  String get dataClearOffline;

  /// No description provided for @dataClearOfflineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove already synchronised offline copies from this device'**
  String get dataClearOfflineSubtitle;

  /// No description provided for @dataWifiOnly.
  ///
  /// In en, this message translates to:
  /// **'Sync on Wi-Fi only'**
  String get dataWifiOnly;

  /// No description provided for @dataWifiOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Avoid synchronisation over mobile data'**
  String get dataWifiOnlySubtitle;

  /// No description provided for @dataMobileData.
  ///
  /// In en, this message translates to:
  /// **'Use mobile data'**
  String get dataMobileData;

  /// No description provided for @dataMobileDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow synchronisation over a mobile network'**
  String get dataMobileDataSubtitle;

  /// No description provided for @dataAutomaticDownloads.
  ///
  /// In en, this message translates to:
  /// **'Automatic downloads'**
  String get dataAutomaticDownloads;

  /// No description provided for @dataAutomaticDownloadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically download content available offline'**
  String get dataAutomaticDownloadsSubtitle;

  /// No description provided for @tripsTitle.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get tripsTitle;

  /// No description provided for @tripsNewTrip.
  ///
  /// In en, this message translates to:
  /// **'New trip'**
  String get tripsNewTrip;

  /// No description provided for @tripsInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get tripsInProgress;

  /// No description provided for @tripsUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tripsUpcoming;

  /// No description provided for @tripsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tripsCompleted;

  /// No description provided for @tripsGroupNow.
  ///
  /// In en, this message translates to:
  /// **'Ongoing and upcoming'**
  String get tripsGroupNow;

  /// No description provided for @tripsGroupArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get tripsGroupArchive;

  /// No description provided for @tripsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip} other{{count} trips}} · {planned} planned'**
  String tripsSummary(int count, int planned);

  /// No description provided for @tripsInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{leaving today} =1{in 1 day} other{in {days} days}}'**
  String tripsInDays(int days);

  /// No description provided for @tripsTravellers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 traveller} other{{count} travellers}}'**
  String tripsTravellers(int count);

  /// No description provided for @tripsDone.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get tripsDone;

  /// No description provided for @tripsArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get tripsArchived;

  /// No description provided for @tripsFilterShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get tripsFilterShow;

  /// No description provided for @tripsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tripsFilterAll;

  /// No description provided for @tripsDayProgress.
  ///
  /// In en, this message translates to:
  /// **'Day {currentDay} of {totalDays}'**
  String tripsDayProgress(int currentDay, int totalDays);

  /// No description provided for @tripsCompletedStatus.
  ///
  /// In en, this message translates to:
  /// **'Trip completed'**
  String get tripsCompletedStatus;

  /// No description provided for @createTripTitle.
  ///
  /// In en, this message translates to:
  /// **'New trip'**
  String get createTripTitle;

  /// No description provided for @createTripChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get createTripChangePhoto;

  /// No description provided for @createTripName.
  ///
  /// In en, this message translates to:
  /// **'Trip name'**
  String get createTripName;

  /// No description provided for @createTripNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Japan 2027'**
  String get createTripNameHint;

  /// No description provided for @createTripDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get createTripDestination;

  /// No description provided for @createTripDestinationHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a destination'**
  String get createTripDestinationHint;

  /// No description provided for @createTripDates.
  ///
  /// In en, this message translates to:
  /// **'DATES'**
  String get createTripDates;

  /// No description provided for @createTripDepartureDate.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get createTripDepartureDate;

  /// No description provided for @createTripReturnDate.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get createTripReturnDate;

  /// No description provided for @createTripCurrency.
  ///
  /// In en, this message translates to:
  /// **'Main currency'**
  String get createTripCurrency;

  /// No description provided for @createTripCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a currency'**
  String get createTripCurrencyHint;

  /// No description provided for @createTripStorageSection.
  ///
  /// In en, this message translates to:
  /// **'TRIP STORAGE'**
  String get createTripStorageSection;

  /// No description provided for @createTripStorage.
  ///
  /// In en, this message translates to:
  /// **'Configure storage'**
  String get createTripStorage;

  /// No description provided for @createTripStorageConfigured.
  ///
  /// In en, this message translates to:
  /// **'CONFIGURED'**
  String get createTripStorageConfigured;

  /// No description provided for @createTripStorageRequirementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your trip first'**
  String get createTripStorageRequirementsTitle;

  /// No description provided for @createTripStorageRequirementsMessage.
  ///
  /// In en, this message translates to:
  /// **'To configure storage, complete the following first:'**
  String get createTripStorageRequirementsMessage;

  /// No description provided for @createTripStorageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive, OneDrive or Dropbox.'**
  String get createTripStorageSubtitle;

  /// No description provided for @createTripCreate.
  ///
  /// In en, this message translates to:
  /// **'CREATE TRIP'**
  String get createTripCreate;

  /// No description provided for @createTripStepNameDates.
  ///
  /// In en, this message translates to:
  /// **'Name and dates'**
  String get createTripStepNameDates;

  /// No description provided for @createTripStepDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get createTripStepDestination;

  /// No description provided for @createTripStepCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get createTripStepCover;

  /// No description provided for @createTripStepFolder.
  ///
  /// In en, this message translates to:
  /// **'Memories folder'**
  String get createTripStepFolder;

  /// No description provided for @createTripStepsDuration.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}, {nights, plural, =0{no nights} =1{1 night} other{{nights} nights}}. The dates set the phases: Before, During, After.'**
  String createTripStepsDuration(int days, int nights);

  /// No description provided for @createTripStepsWhere.
  ///
  /// In en, this message translates to:
  /// **'Where are you going?'**
  String get createTripStepsWhere;

  /// No description provided for @createTripAddCity.
  ///
  /// In en, this message translates to:
  /// **'Add another city'**
  String get createTripAddCity;

  /// No description provided for @createTripRemoveCity.
  ///
  /// In en, this message translates to:
  /// **'Remove the city'**
  String get createTripRemoveCity;

  /// No description provided for @createTripCitiesHint.
  ///
  /// In en, this message translates to:
  /// **'You can choose more than one city.'**
  String get createTripCitiesHint;

  /// No description provided for @createTripLocalCurrency.
  ///
  /// In en, this message translates to:
  /// **'Local currency: {currency}.'**
  String createTripLocalCurrency(String currency);

  /// No description provided for @createTripCoverHint.
  ///
  /// In en, this message translates to:
  /// **'Ready-made covers (theme colours) or your own photo.'**
  String get createTripCoverHint;

  /// No description provided for @createTripCoverOwn.
  ///
  /// In en, this message translates to:
  /// **'Upload your own photo'**
  String get createTripCoverOwn;

  /// No description provided for @createTripCoverDawn.
  ///
  /// In en, this message translates to:
  /// **'Dawn'**
  String get createTripCoverDawn;

  /// No description provided for @createTripCoverSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get createTripCoverSunset;

  /// No description provided for @createTripCoverSea.
  ///
  /// In en, this message translates to:
  /// **'Sea'**
  String get createTripCoverSea;

  /// No description provided for @createTripCoverMountain.
  ///
  /// In en, this message translates to:
  /// **'Mountains'**
  String get createTripCoverMountain;

  /// No description provided for @createTripCoverCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get createTripCoverCity;

  /// No description provided for @createTripCoverNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get createTripCoverNight;

  /// No description provided for @createTripCoverSakura.
  ///
  /// In en, this message translates to:
  /// **'Sakura'**
  String get createTripCoverSakura;

  /// No description provided for @createTripCoverSand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get createTripCoverSand;

  /// No description provided for @createTripFolderHikari.
  ///
  /// In en, this message translates to:
  /// **'Memory photos, receipts, bookings, tickets and PDFs go in the trip’s Google Drive folder. The app only saves the link.'**
  String get createTripFolderHikari;

  /// No description provided for @createTripFolderChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose or create the folder'**
  String get createTripFolderChoose;

  /// No description provided for @createTripFolderOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional: you can do it later too.'**
  String get createTripFolderOptional;

  /// No description provided for @createTripCreateSteps.
  ///
  /// In en, this message translates to:
  /// **'Create the trip'**
  String get createTripCreateSteps;

  /// No description provided for @tripCreatedTitle.
  ///
  /// In en, this message translates to:
  /// **'{tripName} is ready!'**
  String tripCreatedTitle(String tripName);

  /// No description provided for @tripCreatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your trip has been created. Invite your travel companions or enter the trip and start organising it.'**
  String get tripCreatedSubtitle;

  /// No description provided for @tripCreatedInviteTravellers.
  ///
  /// In en, this message translates to:
  /// **'Invite travellers'**
  String get tripCreatedInviteTravellers;

  /// No description provided for @tripCreatedCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get tripCreatedCopyLink;

  /// No description provided for @tripCreatedShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get tripCreatedShare;

  /// No description provided for @tripCreatedEnterTrip.
  ///
  /// In en, this message translates to:
  /// **'Enter trip'**
  String get tripCreatedEnterTrip;

  /// No description provided for @tripCreatedDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{You leave today.} =1{1 day to go.} other{{days} days to go.}}'**
  String tripCreatedDaysLeft(int days);

  /// No description provided for @tripCreatedImportant.
  ///
  /// In en, this message translates to:
  /// **'Shall we start with the important things?'**
  String get tripCreatedImportant;

  /// No description provided for @tripCreatedInviteHint.
  ///
  /// In en, this message translates to:
  /// **'A link to send to the group'**
  String get tripCreatedInviteHint;

  /// No description provided for @tripCreatedFirstStay.
  ///
  /// In en, this message translates to:
  /// **'Add the first stay'**
  String get tripCreatedFirstStay;

  /// No description provided for @tripCreatedFirstStayHint.
  ///
  /// In en, this message translates to:
  /// **'It counts towards readiness'**
  String get tripCreatedFirstStayHint;

  /// No description provided for @tripCreatedGoToTrip.
  ///
  /// In en, this message translates to:
  /// **'Go to the trip'**
  String get tripCreatedGoToTrip;

  /// No description provided for @tripsUpcomingStatus.
  ///
  /// In en, this message translates to:
  /// **'Upcoming trip'**
  String get tripsUpcomingStatus;

  /// No description provided for @tripNavTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get tripNavTrips;

  /// No description provided for @tripNavItinerary.
  ///
  /// In en, this message translates to:
  /// **'Itinerary'**
  String get tripNavItinerary;

  /// No description provided for @tripNavBucketList.
  ///
  /// In en, this message translates to:
  /// **'Bucket List'**
  String get tripNavBucketList;

  /// No description provided for @tripNavMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tripNavMore;

  /// No description provided for @tripSideBarTrip.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get tripSideBarTrip;

  /// No description provided for @tripMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tripMoreTitle;

  /// No description provided for @tripMoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything related to your trip'**
  String get tripMoreSubtitle;

  /// No description provided for @tripMoreRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get tripMoreRestaurants;

  /// No description provided for @tripMoreRestaurantsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organise restaurants and places to eat'**
  String get tripMoreRestaurantsSubtitle;

  /// No description provided for @tripMoreHotels.
  ///
  /// In en, this message translates to:
  /// **'Hotels and accommodation'**
  String get tripMoreHotels;

  /// No description provided for @tripMoreHotelsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage hotels and accommodation'**
  String get tripMoreHotelsSubtitle;

  /// No description provided for @tripMoreShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get tripMoreShopping;

  /// No description provided for @tripMoreShoppingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save shops and places for shopping'**
  String get tripMoreShoppingSubtitle;

  /// No description provided for @tripMoreTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get tripMoreTransport;

  /// No description provided for @tripMoreTransportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organise transport for your trip'**
  String get tripMoreTransportSubtitle;

  /// No description provided for @tripMoreBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get tripMoreBookings;

  /// No description provided for @tripMoreBookingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tickets, admissions and bookings'**
  String get tripMoreBookingsSubtitle;

  /// No description provided for @tripMoreSavedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get tripMoreSavedPlaces;

  /// No description provided for @tripMoreSavedPlacesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep useful places for your trip together'**
  String get tripMoreSavedPlacesSubtitle;

  /// No description provided for @tripMoreMemories.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get tripMoreMemories;

  /// No description provided for @tripMoreMemoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Photos, videos and moments from your trip'**
  String get tripMoreMemoriesSubtitle;

  /// No description provided for @tripMoreNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get tripMoreNotes;

  /// No description provided for @tripMoreNotesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notes and useful information'**
  String get tripMoreNotesSubtitle;

  /// No description provided for @tripMoreSettings.
  ///
  /// In en, this message translates to:
  /// **'Trip settings'**
  String get tripMoreSettings;

  /// No description provided for @tripMoreSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage trip information, privacy and options'**
  String get tripMoreSettingsSubtitle;

  /// No description provided for @tripRestaurantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get tripRestaurantsTitle;

  /// No description provided for @tripHotelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hotels and accommodation'**
  String get tripHotelsTitle;

  /// No description provided for @tripStaysShort.
  ///
  /// In en, this message translates to:
  /// **'Stays'**
  String get tripStaysShort;

  /// No description provided for @tripShoppingTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get tripShoppingTitle;

  /// No description provided for @tripTransportTitle.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get tripTransportTitle;

  /// No description provided for @tripBookingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get tripBookingsTitle;

  /// No description provided for @tripSavedPlacesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get tripSavedPlacesTitle;

  /// No description provided for @tripMemoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get tripMemoriesTitle;

  /// No description provided for @tripNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get tripNotesTitle;

  /// No description provided for @tripSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip settings'**
  String get tripSettingsTitle;

  /// No description provided for @tripSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage this trip'**
  String get tripSettingsSubtitle;

  /// No description provided for @tripSettingsInformation.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get tripSettingsInformation;

  /// No description provided for @tripSettingsInformationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name, destination, dates and trip details'**
  String get tripSettingsInformationSubtitle;

  /// No description provided for @tripSettingsTravellers.
  ///
  /// In en, this message translates to:
  /// **'Travellers'**
  String get tripSettingsTravellers;

  /// No description provided for @tripSettingsTravellersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage travellers, invitations and roles'**
  String get tripSettingsTravellersSubtitle;

  /// No description provided for @tripSettingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and sharing'**
  String get tripSettingsPrivacy;

  /// No description provided for @tripSettingsPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage trip visibility and sharing'**
  String get tripSettingsPrivacySubtitle;

  /// No description provided for @tripSettingsManagement.
  ///
  /// In en, this message translates to:
  /// **'Trip management'**
  String get tripSettingsManagement;

  /// No description provided for @tripSettingsManagementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trip status, archiving, duplication and deletion'**
  String get tripSettingsManagementSubtitle;

  /// No description provided for @tripSettingsInformationShort.
  ///
  /// In en, this message translates to:
  /// **'Name, dates, destination, cover'**
  String get tripSettingsInformationShort;

  /// No description provided for @tripSettingsTravellersShort.
  ///
  /// In en, this message translates to:
  /// **'People, invites and roles'**
  String get tripSettingsTravellersShort;

  /// No description provided for @tripSettingsPrivacyShort.
  ///
  /// In en, this message translates to:
  /// **'Access, invite link, archive'**
  String get tripSettingsPrivacyShort;

  /// No description provided for @tripSettingsManagementShort.
  ///
  /// In en, this message translates to:
  /// **'Status, archive, duplicate, delete'**
  String get tripSettingsManagementShort;

  /// No description provided for @tripPrivacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Control access, invitations and sharing for this trip.'**
  String get tripPrivacyIntro;

  /// No description provided for @tripPrivacyAccess.
  ///
  /// In en, this message translates to:
  /// **'Trip access'**
  String get tripPrivacyAccess;

  /// No description provided for @tripPrivacyInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Invitation link'**
  String get tripPrivacyInviteLink;

  /// No description provided for @tripPrivacyTravellers.
  ///
  /// In en, this message translates to:
  /// **'Travellers'**
  String get tripPrivacyTravellers;

  /// No description provided for @tripPrivacyTravellersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View and manage trip participants'**
  String get tripPrivacyTravellersSubtitle;

  /// No description provided for @tripPrivacyRoles.
  ///
  /// In en, this message translates to:
  /// **'Roles and permissions'**
  String get tripPrivacyRoles;

  /// No description provided for @tripManagementLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load trip management information.'**
  String get tripManagementLoadError;

  /// No description provided for @tripManagementDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate trip'**
  String get tripManagementDuplicate;

  /// No description provided for @tripManagementDuplicateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copies name, dates, destination and bucket list'**
  String get tripManagementDuplicateSubtitle;

  /// No description provided for @tripManagementDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete trip'**
  String get tripManagementDelete;

  /// No description provided for @tripManagementDeleteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete the trip data from Amaterasu; personal cloud files remain untouched'**
  String get tripManagementDeleteSubtitle;

  /// No description provided for @tripMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tripMapTitle;

  /// No description provided for @tripExpensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get tripExpensesTitle;

  /// No description provided for @tripTravellersTitle.
  ///
  /// In en, this message translates to:
  /// **'Travellers'**
  String get tripTravellersTitle;

  /// No description provided for @tripTravellersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View the people taking part in the trip'**
  String get tripTravellersSubtitle;

  /// No description provided for @tripMapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View and organise places for your trip'**
  String get tripMapSubtitle;

  /// No description provided for @tripExpensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage expenses, splits and reimbursements'**
  String get tripExpensesSubtitle;

  /// No description provided for @tripOverviewNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip not found'**
  String get tripOverviewNotFound;

  /// No description provided for @tripOverviewError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the trip'**
  String get tripOverviewError;

  /// No description provided for @tripCoverRemoveError.
  ///
  /// In en, this message translates to:
  /// **'The cover could not be removed.'**
  String get tripCoverRemoveError;

  /// No description provided for @tripCoverCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get tripCoverCamera;

  /// No description provided for @tripCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip cover'**
  String get tripCoverTitle;

  /// No description provided for @tripCoverAdd.
  ///
  /// In en, this message translates to:
  /// **'Add cover'**
  String get tripCoverAdd;

  /// No description provided for @tripCoverRemoved.
  ///
  /// In en, this message translates to:
  /// **'Cover removed'**
  String get tripCoverRemoved;

  /// No description provided for @tripCoverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover updated'**
  String get tripCoverUpdated;

  /// No description provided for @tripCoverGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get tripCoverGallery;

  /// No description provided for @tripCoverPickerError.
  ///
  /// In en, this message translates to:
  /// **'The cover could not be selected.'**
  String get tripCoverPickerError;

  /// No description provided for @tripCoverUploadError.
  ///
  /// In en, this message translates to:
  /// **'The cover could not be uploaded.'**
  String get tripCoverUploadError;

  /// No description provided for @tripCoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the image that represents your trip'**
  String get tripCoverSubtitle;

  /// No description provided for @tripCoverChange.
  ///
  /// In en, this message translates to:
  /// **'Change cover'**
  String get tripCoverChange;

  /// No description provided for @tripCoverRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove cover'**
  String get tripCoverRemove;

  /// No description provided for @destinationPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose destination'**
  String get destinationPickerTitle;

  /// No description provided for @destinationPickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a country or city...'**
  String get destinationPickerSearchHint;

  /// No description provided for @destinationPickerMapLabel.
  ///
  /// In en, this message translates to:
  /// **'WORLD MAP'**
  String get destinationPickerMapLabel;

  /// No description provided for @destinationPickerConfirm.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM'**
  String get destinationPickerConfirm;

  /// No description provided for @destinationPickerNoResults.
  ///
  /// In en, this message translates to:
  /// **'No destinations found'**
  String get destinationPickerNoResults;

  /// No description provided for @destinationGenericError.
  ///
  /// In en, this message translates to:
  /// **'The search could not be completed. Please try again.'**
  String get destinationGenericError;

  /// No description provided for @destinationMapResolving.
  ///
  /// In en, this message translates to:
  /// **'Identifying location...'**
  String get destinationMapResolving;

  /// No description provided for @destinationMapNoPlace.
  ///
  /// In en, this message translates to:
  /// **'No geographic location was found at this point.'**
  String get destinationMapNoPlace;

  /// No description provided for @destinationMapTapToExplore.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to explore'**
  String get destinationMapTapToExplore;

  /// No description provided for @destinationMapTwoFingers.
  ///
  /// In en, this message translates to:
  /// **'Use two fingers to explore'**
  String get destinationMapTwoFingers;

  /// No description provided for @createTripCurrencyNoResults.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get createTripCurrencyNoResults;

  /// No description provided for @createTripCurrencySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search currency...'**
  String get createTripCurrencySearchHint;

  /// No description provided for @tripCloudTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip storage'**
  String get tripCloudTitle;

  /// No description provided for @tripCloudHeading.
  ///
  /// In en, this message translates to:
  /// **'Where would you like to keep your memories?'**
  String get tripCloudHeading;

  /// No description provided for @tripCloudDescription.
  ///
  /// In en, this message translates to:
  /// **'Connect your cloud service. Amaterasu will create the trip folder inside the main folder you choose.'**
  String get tripCloudDescription;

  /// No description provided for @tripCloudGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get tripCloudGoogleDrive;

  /// No description provided for @tripCloudGoogleDriveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Drive and choose the main folder'**
  String get tripCloudGoogleDriveSubtitle;

  /// No description provided for @tripCloudOneDrive.
  ///
  /// In en, this message translates to:
  /// **'OneDrive'**
  String get tripCloudOneDrive;

  /// No description provided for @tripCloudDropbox.
  ///
  /// In en, this message translates to:
  /// **'Dropbox'**
  String get tripCloudDropbox;

  /// No description provided for @tripCloudProviderComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Setup coming soon'**
  String get tripCloudProviderComingSoon;

  /// No description provided for @tripCloudPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu will only request access required for files and folders used with the app.'**
  String get tripCloudPrivacyNote;

  /// No description provided for @tripCloudGoogleDriveLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Where should the archive be created?'**
  String get tripCloudGoogleDriveLocationTitle;

  /// No description provided for @tripCloudGoogleDriveLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose My Drive or a specific folder. The trip folder will only be created when you create the trip.'**
  String get tripCloudGoogleDriveLocationDescription;

  /// No description provided for @tripCloudGoogleDriveRoot.
  ///
  /// In en, this message translates to:
  /// **'My Drive'**
  String get tripCloudGoogleDriveRoot;

  /// No description provided for @tripCloudGoogleDriveRootSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create the trip folder directly in your Drive'**
  String get tripCloudGoogleDriveRootSubtitle;

  /// No description provided for @tripCloudGoogleDriveChooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder'**
  String get tripCloudGoogleDriveChooseFolder;

  /// No description provided for @tripCloudGoogleDriveChooseFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open Google Drive and select the parent folder'**
  String get tripCloudGoogleDriveChooseFolderSubtitle;

  /// No description provided for @tripCloudGoogleDriveError.
  ///
  /// In en, this message translates to:
  /// **'Google Drive could not be configured. Please try again.'**
  String get tripCloudGoogleDriveError;

  /// No description provided for @createTripCreationError.
  ///
  /// In en, this message translates to:
  /// **'The trip could not be created. Please try again.'**
  String get createTripCreationError;

  /// No description provided for @tripManagementDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete trip?'**
  String get tripManagementDeleteTitle;

  /// No description provided for @tripManagementDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete trip'**
  String get tripManagementDeleteConfirm;

  /// No description provided for @tripManagementCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get tripManagementCancel;

  /// No description provided for @tripManagementOperationError.
  ///
  /// In en, this message translates to:
  /// **'The operation failed. Please try again.'**
  String get tripManagementOperationError;

  /// No description provided for @tripInformationSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip information'**
  String get tripInformationSectionTitle;

  /// No description provided for @tripInformationName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get tripInformationName;

  /// No description provided for @tripInformationDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get tripInformationDestination;

  /// No description provided for @tripInformationStartDate.
  ///
  /// In en, this message translates to:
  /// **'Departure date'**
  String get tripInformationStartDate;

  /// No description provided for @tripInformationEndDate.
  ///
  /// In en, this message translates to:
  /// **'Return date'**
  String get tripInformationEndDate;

  /// No description provided for @tripInformationDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get tripInformationDescription;

  /// No description provided for @tripInformationDescriptionEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add a description'**
  String get tripInformationDescriptionEmpty;

  /// No description provided for @tripInformationCurrency.
  ///
  /// In en, this message translates to:
  /// **'Main currency'**
  String get tripInformationCurrency;

  /// No description provided for @tripInformationSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get tripInformationSave;

  /// No description provided for @tripInformationCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get tripInformationCancel;

  /// No description provided for @tripInformationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Trip information updated.'**
  String get tripInformationUpdated;

  /// No description provided for @tripInformationUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Unable to update the trip information.'**
  String get tripInformationUpdateError;

  /// No description provided for @tripInviteAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip invitation'**
  String get tripInviteAppBarTitle;

  /// No description provided for @tripInviteHeading.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been invited to a trip'**
  String get tripInviteHeading;

  /// No description provided for @tripInviteInvited.
  ///
  /// In en, this message translates to:
  /// **'You are invited'**
  String get tripInviteInvited;

  /// No description provided for @tripInviteHikari.
  ///
  /// In en, this message translates to:
  /// **'Come in and you will find the group’s itinerary, stays and bucket list.'**
  String get tripInviteHikari;

  /// No description provided for @tripInviteJoin.
  ///
  /// In en, this message translates to:
  /// **'Ask to join'**
  String get tripInviteJoin;

  /// No description provided for @tripInviteOnlyUsername.
  ///
  /// In en, this message translates to:
  /// **'The others will only see your username.'**
  String get tripInviteOnlyUsername;

  /// No description provided for @tripInviteUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitation unavailable'**
  String get tripInviteUnavailableTitle;

  /// No description provided for @tripInviteUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'The link may be invalid, revoked or replaced by a newer invitation.'**
  String get tripInviteUnavailableBody;

  /// No description provided for @tripInviteRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tripInviteRetry;

  /// No description provided for @tripCreatedInviteShareSubject.
  ///
  /// In en, this message translates to:
  /// **'Invitation to {tripName}'**
  String tripCreatedInviteShareSubject(String tripName);

  /// No description provided for @tripCreatedInviteShareText.
  ///
  /// In en, this message translates to:
  /// **'Join the trip {tripName} on Amaterasu Trip.\nOpen this invitation:\n{link}'**
  String tripCreatedInviteShareText(String tripName, String link);

  /// No description provided for @tripCreatedInviteError.
  ///
  /// In en, this message translates to:
  /// **'The invitation could not be prepared. Please try again.'**
  String get tripCreatedInviteError;

  /// No description provided for @tripTravellersSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Manage trip participants, invitations and profiles.'**
  String get tripTravellersSettingsIntro;

  /// No description provided for @tripTravellersInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite traveller'**
  String get tripTravellersInvite;

  /// No description provided for @tripTravellersInviteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy or share the link: whoever opens it asks to join'**
  String get tripTravellersInviteSubtitle;

  /// No description provided for @tripTravellersParticipants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get tripTravellersParticipants;

  /// No description provided for @tripTravellersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 in the trip} other{{count} in the trip}}'**
  String tripTravellersCount(int count);

  /// No description provided for @tripTravellersEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no participants in this trip yet.'**
  String get tripTravellersEmpty;

  /// No description provided for @tripTravellersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load trip participants.'**
  String get tripTravellersLoadError;

  /// No description provided for @tripTravellersOwnerRole.
  ///
  /// In en, this message translates to:
  /// **'Organiser'**
  String get tripTravellersOwnerRole;

  /// No description provided for @tripTravellersTravelerRole.
  ///
  /// In en, this message translates to:
  /// **'Can edit'**
  String get tripTravellersTravelerRole;

  /// No description provided for @tripTravellersYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get tripTravellersYou;

  /// No description provided for @tripTravellersOwnerName.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get tripTravellersOwnerName;

  /// No description provided for @tripTravellersTravelerName.
  ///
  /// In en, this message translates to:
  /// **'Traveler'**
  String get tripTravellersTravelerName;

  /// No description provided for @tripTravellersRoleYou.
  ///
  /// In en, this message translates to:
  /// **'{role} · you'**
  String tripTravellersRoleYou(String role);

  /// No description provided for @tripTravellersSensitiveDataNotice.
  ///
  /// In en, this message translates to:
  /// **'The trip profile contains organisational information, such as Internet connectivity and baggage preferences. Answers are visible to trip participants and can be updated by the person they belong to.'**
  String get tripTravellersSensitiveDataNotice;

  /// No description provided for @tripTravellersCopyInvite.
  ///
  /// In en, this message translates to:
  /// **'Copy invitation link'**
  String get tripTravellersCopyInvite;

  /// No description provided for @tripTravellersShareInvite.
  ///
  /// In en, this message translates to:
  /// **'Share invitation'**
  String get tripTravellersShareInvite;

  /// No description provided for @tripTravellersRegenerateInvite.
  ///
  /// In en, this message translates to:
  /// **'Regenerate invitation link'**
  String get tripTravellersRegenerateInvite;

  /// No description provided for @tripTravellersRevokeInvite.
  ///
  /// In en, this message translates to:
  /// **'Revoke invitation link'**
  String get tripTravellersRevokeInvite;

  /// No description provided for @tripTravellersInviteCopied.
  ///
  /// In en, this message translates to:
  /// **'Invitation link copied.'**
  String get tripTravellersInviteCopied;

  /// No description provided for @tripTravellersInviteRegenerated.
  ///
  /// In en, this message translates to:
  /// **'A new invitation link has been generated. The previous link is no longer valid.'**
  String get tripTravellersInviteRegenerated;

  /// No description provided for @tripTravellersInviteRevoked.
  ///
  /// In en, this message translates to:
  /// **'Invitation link revoked.'**
  String get tripTravellersInviteRevoked;

  /// No description provided for @tripTravellersRevokeInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke the invitation link?'**
  String get tripTravellersRevokeInviteTitle;

  /// No description provided for @tripTravellersRevokeInviteBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone with the current link will no longer be able to use it to join the trip.'**
  String get tripTravellersRevokeInviteBody;

  /// No description provided for @tripTravellersRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get tripTravellersRevoke;

  /// No description provided for @tripTravellersCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get tripTravellersCancel;

  /// No description provided for @tripTravellersMembership.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get tripTravellersMembership;

  /// No description provided for @tripTravellersRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get tripTravellersRole;

  /// No description provided for @tripTravellersJoinedAt.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get tripTravellersJoinedAt;

  /// No description provided for @tripTravellersOrganisation.
  ///
  /// In en, this message translates to:
  /// **'Trip organisation'**
  String get tripTravellersOrganisation;

  /// No description provided for @tripTravellersEsim.
  ///
  /// In en, this message translates to:
  /// **'eSIM / internet connection'**
  String get tripTravellersEsim;

  /// No description provided for @tripTravellersCheckedBaggage.
  ///
  /// In en, this message translates to:
  /// **'Checked baggage'**
  String get tripTravellersCheckedBaggage;

  /// No description provided for @tripTravellersCabinBaggage.
  ///
  /// In en, this message translates to:
  /// **'10 kg cabin baggage'**
  String get tripTravellersCabinBaggage;

  /// No description provided for @tripTravellersYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get tripTravellersYes;

  /// No description provided for @tripTravellersNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get tripTravellersNo;

  /// No description provided for @tripTravellersUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get tripTravellersUnknown;

  /// No description provided for @tripTravellersNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get tripTravellersNotProvided;

  /// No description provided for @tripTravellersEditMyProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit my trip profile'**
  String get tripTravellersEditMyProfile;

  /// No description provided for @tripTravellersEditProfileNote.
  ///
  /// In en, this message translates to:
  /// **'This information belongs to this trip. Only you can edit your personal trip-profile information.'**
  String get tripTravellersEditProfileNote;

  /// No description provided for @tripTravellersProfileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Trip profile updated.'**
  String get tripTravellersProfileUpdated;

  /// No description provided for @tripTravellersRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from trip'**
  String get tripTravellersRemove;

  /// No description provided for @tripTravellersLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave trip'**
  String get tripTravellersLeave;

  /// No description provided for @tripTravellersRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove traveller?'**
  String get tripTravellersRemoveTitle;

  /// No description provided for @tripTravellersRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will lose access to the trip and to data shared with trip participants.'**
  String tripTravellersRemoveBody(String name);

  /// No description provided for @tripTravellersRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get tripTravellersRemoveConfirm;

  /// No description provided for @tripTravellersLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the trip?'**
  String get tripTravellersLeaveTitle;

  /// No description provided for @tripTravellersLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'You will lose access to the trip and to data shared with participants. You will only be able to rejoin through a new invitation.'**
  String get tripTravellersLeaveBody;

  /// No description provided for @tripTravellersLeaveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave trip'**
  String get tripTravellersLeaveConfirm;

  /// No description provided for @tripTravellersRemovedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Traveller removed from the trip.'**
  String get tripTravellersRemovedSuccess;

  /// No description provided for @tripTravellersRemoveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete the operation.'**
  String get tripTravellersRemoveError;

  /// No description provided for @tripTravellersOwnerProtected.
  ///
  /// In en, this message translates to:
  /// **'The organiser cannot be removed from the trip. Before leaving, they can pass the role to someone else.'**
  String get tripTravellersOwnerProtected;

  /// No description provided for @tripTravellersOwnerProtectedShort.
  ///
  /// In en, this message translates to:
  /// **'The organizer cannot be removed from the trip.'**
  String get tripTravellersOwnerProtectedShort;

  /// No description provided for @tripPrivacyAccessSection.
  ///
  /// In en, this message translates to:
  /// **'Access and invitations'**
  String get tripPrivacyAccessSection;

  /// No description provided for @tripPrivacyAccessPrivateDetail.
  ///
  /// In en, this message translates to:
  /// **'This trip is private. Only authorised trip members can access it. Amaterasu does not provide a \"public trip\" mode: the invitation link only starts the joining process and does not automatically make someone a member.'**
  String get tripPrivacyAccessPrivateDetail;

  /// No description provided for @tripPrivacyInviteStatusChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get tripPrivacyInviteStatusChecking;

  /// No description provided for @tripPrivacyInviteStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'Not created yet'**
  String get tripPrivacyInviteStatusMissing;

  /// No description provided for @tripPrivacyInviteStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tripPrivacyInviteStatusActive;

  /// No description provided for @tripPrivacyInviteStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Status unavailable'**
  String get tripPrivacyInviteStatusUnavailable;

  /// No description provided for @tripPrivacyInviteLinkWithStatus.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String tripPrivacyInviteLinkWithStatus(String status);

  /// No description provided for @tripPrivacyProfileSection.
  ///
  /// In en, this message translates to:
  /// **'Trip profile data'**
  String get tripPrivacyProfileSection;

  /// No description provided for @tripPrivacyProfileData.
  ///
  /// In en, this message translates to:
  /// **'Travellers\' trip profiles'**
  String get tripPrivacyProfileData;

  /// No description provided for @tripPrivacyProfileDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Travellers\' organisational information'**
  String get tripPrivacyProfileDataSubtitle;

  /// No description provided for @tripPrivacyRolesSection.
  ///
  /// In en, this message translates to:
  /// **'Roles and permissions'**
  String get tripPrivacyRolesSection;

  /// No description provided for @tripPrivacyRolesCurrentAllowed.
  ///
  /// In en, this message translates to:
  /// **'Your role is {role}.'**
  String tripPrivacyRolesCurrentAllowed(String role);

  /// No description provided for @tripPrivacyRolesCurrentReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Your role is {role}. Only the organiser changes roles.'**
  String tripPrivacyRolesCurrentReadOnly(String role);

  /// No description provided for @tripPrivacyExternalSection.
  ///
  /// In en, this message translates to:
  /// **'External sharing'**
  String get tripPrivacyExternalSection;

  /// No description provided for @tripPrivacyExternalArchive.
  ///
  /// In en, this message translates to:
  /// **'External cloud archive'**
  String get tripPrivacyExternalArchive;

  /// No description provided for @tripPrivacyExternalArchiveNone.
  ///
  /// In en, this message translates to:
  /// **'No external cloud archive is currently linked to this trip.'**
  String get tripPrivacyExternalArchiveNone;

  /// No description provided for @tripPrivacyExternalArchiveConnected.
  ///
  /// In en, this message translates to:
  /// **'{provider} is linked to this trip.'**
  String tripPrivacyExternalArchiveConnected(String provider);

  /// No description provided for @tripPrivacyExternalControl.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu invitation links and the cloud archive are separate. Files, available storage and Google Drive, OneDrive or Dropbox permissions remain under the control of the external provider account and are not made public by Amaterasu.'**
  String get tripPrivacyExternalControl;

  /// No description provided for @tripPrivacyAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this trip\'s privacy and sharing settings.'**
  String get tripPrivacyAccessDenied;

  /// No description provided for @tripPrivacyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load privacy and sharing settings.'**
  String get tripPrivacyLoadError;

  /// No description provided for @tripManagementFinalStatusSection.
  ///
  /// In en, this message translates to:
  /// **'Trip status'**
  String get tripManagementFinalStatusSection;

  /// No description provided for @tripManagementFinalTripStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get tripManagementFinalTripStatus;

  /// No description provided for @tripManagementFinalStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tripManagementFinalStatusActive;

  /// No description provided for @tripManagementFinalStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get tripManagementFinalStatusClosed;

  /// No description provided for @tripManagementFinalStatusActiveBody.
  ///
  /// In en, this message translates to:
  /// **'The trip is active and appears normally among current or upcoming trips.'**
  String get tripManagementFinalStatusActiveBody;

  /// No description provided for @tripManagementFinalStatusClosedBody.
  ///
  /// In en, this message translates to:
  /// **'The trip is archived, but remains fully viewable and editable.'**
  String get tripManagementFinalStatusClosedBody;

  /// No description provided for @tripManagementFinalArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive trip'**
  String get tripManagementFinalArchiveAction;

  /// No description provided for @tripManagementFinalArchiveActionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move the trip to archived trips without preventing viewing or editing'**
  String get tripManagementFinalArchiveActionSubtitle;

  /// No description provided for @tripManagementFinalReactivateAction.
  ///
  /// In en, this message translates to:
  /// **'Reactivate trip'**
  String get tripManagementFinalReactivateAction;

  /// No description provided for @tripManagementFinalReactivateActionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Return the trip to active status'**
  String get tripManagementFinalReactivateActionSubtitle;

  /// No description provided for @tripManagementFinalArchiveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive this trip?'**
  String get tripManagementFinalArchiveConfirmTitle;

  /// No description provided for @tripManagementFinalArchiveConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The trip will be marked as archived. All data will remain available and you will still be able to view and edit it.'**
  String get tripManagementFinalArchiveConfirmBody;

  /// No description provided for @tripManagementFinalArchiveConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get tripManagementFinalArchiveConfirmAction;

  /// No description provided for @tripManagementFinalReactivateConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reactivate this trip?'**
  String get tripManagementFinalReactivateConfirmTitle;

  /// No description provided for @tripManagementFinalReactivateConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The trip will return to active status without losing or changing any content.'**
  String get tripManagementFinalReactivateConfirmBody;

  /// No description provided for @tripManagementFinalReactivateConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get tripManagementFinalReactivateConfirmAction;

  /// No description provided for @tripManagementFinalStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Trip status updated'**
  String get tripManagementFinalStatusUpdated;

  /// No description provided for @tripManagementFinalOperationsSection.
  ///
  /// In en, this message translates to:
  /// **'Operations'**
  String get tripManagementFinalOperationsSection;

  /// No description provided for @tripManagementFinalDuplicateConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Duplicate this trip?'**
  String get tripManagementFinalDuplicateConfirmTitle;

  /// No description provided for @tripManagementFinalDuplicateConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Copies name, dates, destination and bucket list. Stays, transport, bookings, itinerary, notes, checklists, memories and expenses are not copied. The person duplicating it will be the only member of the new trip.'**
  String get tripManagementFinalDuplicateConfirmBody;

  /// No description provided for @tripManagementFinalDuplicateConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get tripManagementFinalDuplicateConfirmAction;

  /// No description provided for @tripManagementFinalDuplicateCopyName.
  ///
  /// In en, this message translates to:
  /// **'Copy of {name}'**
  String tripManagementFinalDuplicateCopyName(String name);

  /// No description provided for @tripManagementFinalDuplicateSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip duplicated'**
  String get tripManagementFinalDuplicateSuccessTitle;

  /// No description provided for @tripManagementFinalDuplicateSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'The copy \"{name}\" was created successfully.'**
  String tripManagementFinalDuplicateSuccessBody(String name);

  /// No description provided for @tripManagementFinalDuplicateOpen.
  ///
  /// In en, this message translates to:
  /// **'Open copy'**
  String get tripManagementFinalDuplicateOpen;

  /// No description provided for @tripManagementFinalStayHere.
  ///
  /// In en, this message translates to:
  /// **'Stay here'**
  String get tripManagementFinalStayHere;

  /// No description provided for @tripManagementFinalDangerSection.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get tripManagementFinalDangerSection;

  /// No description provided for @tripManagementFinalDeleteCloudWarning.
  ///
  /// In en, this message translates to:
  /// **'Deleting the trip from Amaterasu does NOT delete personal files stored in Google Drive, OneDrive or Dropbox. Those files remain under the control of the external cloud account.'**
  String get tripManagementFinalDeleteCloudWarning;

  /// No description provided for @tripManagementFinalDeleteConfirmInstruction.
  ///
  /// In en, this message translates to:
  /// **'To confirm permanent deletion, type \"{name}\" exactly.'**
  String tripManagementFinalDeleteConfirmInstruction(String name);

  /// No description provided for @tripManagementFinalDeleteInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Trip name'**
  String get tripManagementFinalDeleteInputLabel;

  /// No description provided for @tripManagementFinalAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to manage this trip.'**
  String get tripManagementFinalAccessDenied;

  /// No description provided for @budgetScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget & Expenses'**
  String get budgetScreenTitle;

  /// No description provided for @budgetAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get budgetAddExpense;

  /// No description provided for @budgetSplitExpense.
  ///
  /// In en, this message translates to:
  /// **'How the expense is split'**
  String get budgetSplitExpense;

  /// No description provided for @budgetSupplierPayments.
  ///
  /// In en, this message translates to:
  /// **'Who paid the supplier'**
  String get budgetSupplierPayments;

  /// No description provided for @budgetBalanceLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to update balances.'**
  String get budgetBalanceLoadError;

  /// No description provided for @budgetMovementConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get budgetMovementConfirmed;

  /// No description provided for @budgetMovementHistory.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement history'**
  String get budgetMovementHistory;

  /// No description provided for @budgetMovementPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get budgetMovementPending;

  /// No description provided for @budgetMovementRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get budgetMovementRejected;

  /// No description provided for @budgetNamesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Traveler names are unavailable.'**
  String get budgetNamesUnavailable;

  /// No description provided for @budgetNoMovements.
  ///
  /// In en, this message translates to:
  /// **'No reimbursements recorded.'**
  String get budgetNoMovements;

  /// No description provided for @budgetNothingToPay.
  ///
  /// In en, this message translates to:
  /// **'No reimbursements to make.'**
  String get budgetNothingToPay;

  /// No description provided for @budgetNothingToReceive.
  ///
  /// In en, this message translates to:
  /// **'No reimbursements to receive.'**
  String get budgetNothingToReceive;

  /// No description provided for @budgetOthersOweYou.
  ///
  /// In en, this message translates to:
  /// **'Owed to you'**
  String get budgetOthersOweYou;

  /// No description provided for @budgetPendingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get budgetPendingConfirmation;

  /// No description provided for @budgetYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get budgetYouOwe;

  /// No description provided for @budgetEven.
  ///
  /// In en, this message translates to:
  /// **'You are even: nothing to pay back or to receive.'**
  String get budgetEven;

  /// No description provided for @budgetMyShareInfo.
  ///
  /// In en, this message translates to:
  /// **'The sum of your shares in the shared expenses you take part in.'**
  String get budgetMyShareInfo;

  /// No description provided for @budgetGroupTotalInfo.
  ///
  /// In en, this message translates to:
  /// **'The total of the shared expenses you take part in, for the whole group.'**
  String get budgetGroupTotalInfo;

  /// No description provided for @budgetIPaidInfo.
  ///
  /// In en, this message translates to:
  /// **'How much you paid out of your pocket for the group.'**
  String get budgetIPaidInfo;

  /// No description provided for @budgetPlanGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Group budget by category'**
  String get budgetPlanGroupTitle;

  /// No description provided for @budgetPlanPersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'My budget by category'**
  String get budgetPlanPersonalTitle;

  /// No description provided for @budgetPlanEdit.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get budgetPlanEdit;

  /// No description provided for @budgetPlanSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get budgetPlanSave;

  /// No description provided for @budgetPlanTotal.
  ///
  /// In en, this message translates to:
  /// **'Planned total: {amount}'**
  String budgetPlanTotal(String amount);

  /// No description provided for @budgetPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Planned amounts in {currency}; leave empty not to set it.'**
  String budgetPlanHint(String currency);

  /// No description provided for @budgetPlanLine.
  ///
  /// In en, this message translates to:
  /// **'Spent {spent} of {planned}'**
  String budgetPlanLine(String spent, String planned);

  /// No description provided for @budgetPlanOverBy.
  ///
  /// In en, this message translates to:
  /// **'Over the plan by {amount}'**
  String budgetPlanOverBy(String amount);

  /// No description provided for @budgetPlanOver.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category over the plan} other{{count} categories over the plan}}'**
  String budgetPlanOver(int count);

  /// No description provided for @budgetPlanPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial: some amounts have no exchange rate.'**
  String get budgetPlanPartial;

  /// No description provided for @budgetSplitAmounts.
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get budgetSplitAmounts;

  /// No description provided for @budgetSplitPercent.
  ///
  /// In en, this message translates to:
  /// **'Percentages'**
  String get budgetSplitPercent;

  /// No description provided for @budgetSplitParts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get budgetSplitParts;

  /// No description provided for @budgetSplitPartsSuffix.
  ///
  /// In en, this message translates to:
  /// **'parts'**
  String get budgetSplitPartsSuffix;

  /// No description provided for @budgetSplitPercentSum.
  ///
  /// In en, this message translates to:
  /// **'Percentages must add up to 100 % (up to two decimals).'**
  String get budgetSplitPercentSum;

  /// No description provided for @budgetSplitPartsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Write a whole number of parts for each person (at least one part in total).'**
  String get budgetSplitPartsInvalid;

  /// No description provided for @privacyExportButton.
  ///
  /// In en, this message translates to:
  /// **'Download my data'**
  String get privacyExportButton;

  /// No description provided for @privacyExpensesReportBody.
  ///
  /// In en, this message translates to:
  /// **'A trip expenses report is downloaded from the trip Export.'**
  String get privacyExpensesReportBody;

  /// No description provided for @privacyExpensesReportOpen.
  ///
  /// In en, this message translates to:
  /// **'Expenses report · {trip}'**
  String privacyExpensesReportOpen(String trip);

  /// No description provided for @privacyExportBusy.
  ///
  /// In en, this message translates to:
  /// **'Preparing the file...'**
  String get privacyExportBusy;

  /// No description provided for @privacyExportDone.
  ///
  /// In en, this message translates to:
  /// **'File downloaded: keep it as a copy of your data.'**
  String get privacyExportDone;

  /// No description provided for @privacyExportError.
  ///
  /// In en, this message translates to:
  /// **'The file could not be created. Please try again.'**
  String get privacyExportError;

  /// No description provided for @memoryPlace.
  ///
  /// In en, this message translates to:
  /// **'Place (optional)'**
  String get memoryPlace;

  /// No description provided for @memoryMap.
  ///
  /// In en, this message translates to:
  /// **'Map of memories'**
  String get memoryMap;

  /// No description provided for @authPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get authPrivacyPolicy;

  /// No description provided for @shoppingMarkBought.
  ///
  /// In en, this message translates to:
  /// **'Mark as bought'**
  String get shoppingMarkBought;

  /// No description provided for @shoppingUnmarkBought.
  ///
  /// In en, this message translates to:
  /// **'Mark as to buy'**
  String get shoppingUnmarkBought;

  /// No description provided for @authCreateAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccountButton;

  /// No description provided for @authConsent.
  ///
  /// In en, this message translates to:
  /// **'I have read the privacy policy and accept the terms.'**
  String get authConsent;

  /// No description provided for @authConsentRead.
  ///
  /// In en, this message translates to:
  /// **'Read the policy'**
  String get authConsentRead;

  /// No description provided for @authConsentMissing.
  ///
  /// In en, this message translates to:
  /// **'To create the account tick \"I have read the privacy policy\".'**
  String get authConsentMissing;

  /// No description provided for @authRegisterMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing: {fields}.'**
  String authRegisterMissing(String fields);

  /// No description provided for @tripHomeReadyWhich.
  ///
  /// In en, this message translates to:
  /// **'{label}: {element}'**
  String tripHomeReadyWhich(String label, String element);

  /// No description provided for @speseRevisionIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{If nobody rejects it, it applies by itself in 1 day} other{If nobody rejects it, it applies by itself in {days} days}}'**
  String speseRevisionIn(int days);

  /// No description provided for @speseRevisionDue.
  ///
  /// In en, this message translates to:
  /// **'3 days have passed with no rejections: the change can be applied.'**
  String get speseRevisionDue;

  /// No description provided for @speseRevisionApply.
  ///
  /// In en, this message translates to:
  /// **'Apply the change'**
  String get speseRevisionApply;

  /// No description provided for @speseRevisionApplyNow.
  ///
  /// In en, this message translates to:
  /// **'Apply now'**
  String get speseRevisionApplyNow;

  /// No description provided for @speseRevisionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get speseRevisionReject;

  /// No description provided for @exportExpensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses report'**
  String get exportExpensesTitle;

  /// No description provided for @exportExpensesBody.
  ///
  /// In en, this message translates to:
  /// **'All the trip expenses with reimbursements and totals: CSV for Excel or a PDF to print. Read only.'**
  String get exportExpensesBody;

  /// No description provided for @exportPdfWithExpenses.
  ///
  /// In en, this message translates to:
  /// **'Add the expenses report'**
  String get exportPdfWithExpenses;

  /// No description provided for @speseSituationTitle.
  ///
  /// In en, this message translates to:
  /// **'Your situation'**
  String get speseSituationTitle;

  /// No description provided for @speseOweYou.
  ///
  /// In en, this message translates to:
  /// **'You are owed {amount}'**
  String speseOweYou(String amount);

  /// No description provided for @speseYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {amount}'**
  String speseYouOwe(String amount);

  /// No description provided for @speseEven.
  ///
  /// In en, this message translates to:
  /// **'You are even'**
  String get speseEven;

  /// No description provided for @speseOweYouLabel.
  ///
  /// In en, this message translates to:
  /// **'They owe you'**
  String get speseOweYouLabel;

  /// No description provided for @speseYouOweLabel.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get speseYouOweLabel;

  /// No description provided for @speseContiTitle.
  ///
  /// In en, this message translates to:
  /// **'Balances'**
  String get speseContiTitle;

  /// No description provided for @speseContiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who owes whom'**
  String get speseContiSubtitle;

  /// No description provided for @speseContiOpen.
  ///
  /// In en, this message translates to:
  /// **'Balances'**
  String get speseContiOpen;

  /// No description provided for @speseSpentLine.
  ///
  /// In en, this message translates to:
  /// **'You spent {mine} · group {group}'**
  String speseSpentLine(String mine, String group);

  /// No description provided for @speseSpentMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 expense not counted yet: its rate is missing} other{{count} expenses not counted yet: their rate is missing}}'**
  String speseSpentMissing(int count);

  /// No description provided for @speseTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get speseTitle;

  /// No description provided for @speseShortest.
  ///
  /// In en, this message translates to:
  /// **'Shortest settle-up'**
  String get speseShortest;

  /// No description provided for @speseShortestCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reimbursement closes everything} other{{count} reimbursements close everything}}'**
  String speseShortestCount(int count);

  /// No description provided for @speseShortestNone.
  ///
  /// In en, this message translates to:
  /// **'No reimbursements needed'**
  String get speseShortestNone;

  /// No description provided for @speseShortestNote.
  ///
  /// In en, this message translates to:
  /// **'It is a suggestion: each reimbursement is then marked below with \"I paid\" and \"I confirm\".'**
  String get speseShortestNote;

  /// No description provided for @speseHikariShortest.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{With 1 refund you are all even. I already worked out the shortest settle-up.} other{With {count} refunds you are all even. I already worked out the shortest settle-up.}}'**
  String speseHikariShortest(int count);

  /// No description provided for @speseDailyGroup.
  ///
  /// In en, this message translates to:
  /// **'Group: {value} per day'**
  String speseDailyGroup(String value);

  /// No description provided for @speseDailyMine.
  ///
  /// In en, this message translates to:
  /// **'You: {value} per day'**
  String speseDailyMine(String value);

  /// No description provided for @speseDailyDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{over 1 day} other{over {count} days}}'**
  String speseDailyDays(int count);

  /// No description provided for @soldiMyShareGroup.
  ///
  /// In en, this message translates to:
  /// **'My share in the group'**
  String get soldiMyShareGroup;

  /// No description provided for @soldiMyTotalCost.
  ///
  /// In en, this message translates to:
  /// **'My total cost (planned expenses excluded)'**
  String get soldiMyTotalCost;

  /// No description provided for @soldiReturned.
  ///
  /// In en, this message translates to:
  /// **'of which already given back {value}'**
  String soldiReturned(String value);

  /// No description provided for @soldiExplainTitle.
  ///
  /// In en, this message translates to:
  /// **'How this number is made'**
  String get soldiExplainTitle;

  /// No description provided for @soldiExplainTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get soldiExplainTotal;

  /// No description provided for @soldiExplainNone.
  ///
  /// In en, this message translates to:
  /// **'No items.'**
  String get soldiExplainNone;

  /// No description provided for @soldiExplainUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled expense'**
  String get soldiExplainUntitled;

  /// No description provided for @soldiExplainHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to see the items'**
  String get soldiExplainHint;

  /// No description provided for @soldiClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get soldiClose;

  /// No description provided for @soldiDailyTripDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{over 1 trip day} other{over {count} trip days}}'**
  String soldiDailyTripDays(int count);

  /// No description provided for @speseTableDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get speseTableDate;

  /// No description provided for @speseTableStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get speseTableStatus;

  /// No description provided for @speseTablePaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get speseTablePaidBy;

  /// No description provided for @speseCardPaidBy.
  ///
  /// In en, this message translates to:
  /// **'{category} · paid by {names}'**
  String speseCardPaidBy(String category, String names);

  /// No description provided for @speseCardYourShare.
  ///
  /// In en, this message translates to:
  /// **'your share {amount}'**
  String speseCardYourShare(String amount);

  /// No description provided for @speseViewTable.
  ///
  /// In en, this message translates to:
  /// **'Table view'**
  String get speseViewTable;

  /// No description provided for @speseViewCards.
  ///
  /// In en, this message translates to:
  /// **'Card view'**
  String get speseViewCards;

  /// No description provided for @speseNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New expense'**
  String get speseNewTitle;

  /// No description provided for @speseQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick expense'**
  String get speseQuickTitle;

  /// No description provided for @speseStepWhat.
  ///
  /// In en, this message translates to:
  /// **'How much and what'**
  String get speseStepWhat;

  /// No description provided for @speseAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get speseAmount;

  /// No description provided for @speseName.
  ///
  /// In en, this message translates to:
  /// **'What you paid for'**
  String get speseName;

  /// No description provided for @speseCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get speseCurrency;

  /// No description provided for @speseCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get speseCategory;

  /// No description provided for @speseGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get speseGroup;

  /// No description provided for @speseMine.
  ///
  /// In en, this message translates to:
  /// **'Only mine'**
  String get speseMine;

  /// No description provided for @speseWhoPaid.
  ///
  /// In en, this message translates to:
  /// **'Who paid'**
  String get speseWhoPaid;

  /// No description provided for @speseYouPaid.
  ///
  /// In en, this message translates to:
  /// **'You paid. If someone else paid, they will record it.'**
  String get speseYouPaid;

  /// No description provided for @speseAlreadyPaid.
  ///
  /// In en, this message translates to:
  /// **'Already paid'**
  String get speseAlreadyPaid;

  /// No description provided for @speseToPay.
  ///
  /// In en, this message translates to:
  /// **'To pay'**
  String get speseToPay;

  /// No description provided for @speseForeseen.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get speseForeseen;

  /// No description provided for @speseHowSplit.
  ///
  /// In en, this message translates to:
  /// **'How it is split'**
  String get speseHowSplit;

  /// No description provided for @speseSplitEqual.
  ///
  /// In en, this message translates to:
  /// **'Equal'**
  String get speseSplitEqual;

  /// No description provided for @speseSplitAmounts.
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get speseSplitAmounts;

  /// No description provided for @speseSplitPercent.
  ///
  /// In en, this message translates to:
  /// **'%'**
  String get speseSplitPercent;

  /// No description provided for @speseSplitParts.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get speseSplitParts;

  /// No description provided for @speseWhoTakesPart.
  ///
  /// In en, this message translates to:
  /// **'Who takes part'**
  String get speseWhoTakesPart;

  /// No description provided for @speseShareOf.
  ///
  /// In en, this message translates to:
  /// **'Share: {amount}'**
  String speseShareOf(String amount);

  /// No description provided for @speseCheck.
  ///
  /// In en, this message translates to:
  /// **'Check and save'**
  String get speseCheck;

  /// No description provided for @speseReceipt.
  ///
  /// In en, this message translates to:
  /// **'Attach receipt (link to the trip Drive folder, optional)'**
  String get speseReceipt;

  /// No description provided for @speseQuickHint.
  ///
  /// In en, this message translates to:
  /// **'Split equally among everyone; complete the rest later.'**
  String get speseQuickHint;

  /// No description provided for @speseErrorAmount.
  ///
  /// In en, this message translates to:
  /// **'Write a valid amount.'**
  String get speseErrorAmount;

  /// No description provided for @speseErrorName.
  ///
  /// In en, this message translates to:
  /// **'Write what you paid for.'**
  String get speseErrorName;

  /// No description provided for @speseErrorPeople.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one person.'**
  String get speseErrorPeople;

  /// No description provided for @speseErrorSplit.
  ///
  /// In en, this message translates to:
  /// **'The shares do not add up to the total.'**
  String get speseErrorSplit;

  /// No description provided for @speseSaveError.
  ///
  /// In en, this message translates to:
  /// **'The expense could not be saved. Try again.'**
  String get speseSaveError;

  /// No description provided for @speseSaved.
  ///
  /// In en, this message translates to:
  /// **'Expense saved!'**
  String get speseSaved;

  /// No description provided for @dataOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get dataOnDevice;

  /// No description provided for @dataClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get dataClearCache;

  /// No description provided for @dataClearCacheSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Photos and maps saved on this device. Your data stays on the server.'**
  String get dataClearCacheSubtitle;

  /// No description provided for @dataClearCacheOfflineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Photos, maps and the copy of your trips on this device. Your data stays on the server.'**
  String get dataClearCacheOfflineSubtitle;

  /// No description provided for @dataClearCacheConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear the cache?'**
  String get dataClearCacheConfirmTitle;

  /// No description provided for @dataClearCacheConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Photos, maps and the copy of your trips on this device are erased, then the page reloads. Your data stays on the server.'**
  String get dataClearCacheConfirmBody;

  /// No description provided for @dataClearCacheConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get dataClearCacheConfirm;

  /// No description provided for @dataOfflineTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips on this device'**
  String get dataOfflineTrips;

  /// No description provided for @dataOfflineNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get dataOfflineNotDownloaded;

  /// No description provided for @dataOfflineDownloaded.
  ///
  /// In en, this message translates to:
  /// **'On this device · {size} · {date}'**
  String dataOfflineDownloaded(String size, String date);

  /// No description provided for @dataOfflineDownload.
  ///
  /// In en, this message translates to:
  /// **'Download to use offline'**
  String get dataOfflineDownload;

  /// No description provided for @dataOfflineRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from device'**
  String get dataOfflineRemove;

  /// No description provided for @dataOfflineDone.
  ///
  /// In en, this message translates to:
  /// **'{trip} is on this device.'**
  String dataOfflineDone(String trip);

  /// No description provided for @dataOfflineFailed.
  ///
  /// In en, this message translates to:
  /// **'I could not download it. Try again with a connection.'**
  String get dataOfflineFailed;

  /// No description provided for @dataOfflineRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove the trip from this device?'**
  String get dataOfflineRemoveTitle;

  /// No description provided for @dataOfflineRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'The copy on this device is erased and the page reloads. The other downloaded trips download again by themselves.'**
  String get dataOfflineRemoveBody;

  /// No description provided for @dataOfflineLimits.
  ///
  /// In en, this message translates to:
  /// **'Offline, downloaded trips can be viewed while the page stays open; changes are sent when the connection is back, expenses need a connection. Google Maps and place photos do not work offline.'**
  String get dataOfflineLimits;

  /// No description provided for @dataOfflineSpace.
  ///
  /// In en, this message translates to:
  /// **'Space used'**
  String get dataOfflineSpace;

  /// No description provided for @dataOfflineSpaceValue.
  ///
  /// In en, this message translates to:
  /// **'{size} used by Amaterasu Trip on this device'**
  String dataOfflineSpaceValue(String size);

  /// No description provided for @dataOfflineSpaceUnknown.
  ///
  /// In en, this message translates to:
  /// **'This browser does not say'**
  String get dataOfflineSpaceUnknown;

  /// No description provided for @dataCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared.'**
  String get dataCacheCleared;

  /// No description provided for @sectionsInfoPanelEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap a card: its details appear here.'**
  String get sectionsInfoPanelEmpty;

  /// No description provided for @sectionsInfoPanelHikari.
  ///
  /// In en, this message translates to:
  /// **'Tap an item to see its details.'**
  String get sectionsInfoPanelHikari;

  /// No description provided for @sectionsDetailEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get sectionsDetailEdit;

  /// No description provided for @cropTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust the photo'**
  String get cropTitle;

  /// No description provided for @cropCover.
  ///
  /// In en, this message translates to:
  /// **'Cover 16:9'**
  String get cropCover;

  /// No description provided for @cropSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get cropSquare;

  /// No description provided for @cropFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get cropFree;

  /// No description provided for @cropRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get cropRotate;

  /// No description provided for @cropUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get cropUse;

  /// No description provided for @cropHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move · pinch or use the wheel to zoom'**
  String get cropHint;

  /// No description provided for @cropError.
  ///
  /// In en, this message translates to:
  /// **'The photo could not be cropped.'**
  String get cropError;

  /// No description provided for @restaurantPriceCheap.
  ///
  /// In en, this message translates to:
  /// **'Cheap'**
  String get restaurantPriceCheap;

  /// No description provided for @restaurantPriceMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get restaurantPriceMedium;

  /// No description provided for @restaurantPriceMediumHigh.
  ///
  /// In en, this message translates to:
  /// **'Medium-high'**
  String get restaurantPriceMediumHigh;

  /// No description provided for @restaurantPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get restaurantPriceHigh;

  /// No description provided for @tripNavToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tripNavToday;

  /// No description provided for @tripNavMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tripNavMap;

  /// No description provided for @tripNavQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get tripNavQuick;

  /// No description provided for @tripNavSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get tripNavSummary;

  /// No description provided for @tripNavMemories.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get tripNavMemories;

  /// No description provided for @tripNavAccounts.
  ///
  /// In en, this message translates to:
  /// **'Balances'**
  String get tripNavAccounts;

  /// No description provided for @tripQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get tripQuickTitle;

  /// No description provided for @tripQuickExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get tripQuickExpense;

  /// No description provided for @tripQuickExpenseHint.
  ///
  /// In en, this message translates to:
  /// **'Opens the trip expenses'**
  String get tripQuickExpenseHint;

  /// No description provided for @tripQuickNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get tripQuickNote;

  /// No description provided for @tripQuickNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Opens the trip notes'**
  String get tripQuickNoteHint;

  /// No description provided for @tripQuickSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only what you need on the go, with one tap.'**
  String get tripQuickSubtitle;

  /// No description provided for @tripQuickFastExpense.
  ///
  /// In en, this message translates to:
  /// **'Quick expense'**
  String get tripQuickFastExpense;

  /// No description provided for @tripQuickFastExpenseHint.
  ///
  /// In en, this message translates to:
  /// **'Amount and who paid, the rest later'**
  String get tripQuickFastExpenseHint;

  /// No description provided for @tripQuickDayNote.
  ///
  /// In en, this message translates to:
  /// **'Note of the day'**
  String get tripQuickDayNote;

  /// No description provided for @tripQuickDayNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Two lines in the diary'**
  String get tripQuickDayNoteHint;

  /// No description provided for @tripQuickPlace.
  ///
  /// In en, this message translates to:
  /// **'Place found now'**
  String get tripQuickPlace;

  /// No description provided for @tripQuickPlaceHint.
  ///
  /// In en, this message translates to:
  /// **'Save it in Saved places'**
  String get tripQuickPlaceHint;

  /// No description provided for @tripQuickDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get tripQuickDone;

  /// No description provided for @tripQuickDoneHint.
  ///
  /// In en, this message translates to:
  /// **'Tick the current stop'**
  String get tripQuickDoneHint;

  /// No description provided for @tripQuickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photos in Memories'**
  String get tripQuickPhoto;

  /// No description provided for @tripQuickPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Opens the shared folder'**
  String get tripQuickPhotoHint;

  /// No description provided for @tripQuickClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tripQuickClose;

  /// No description provided for @tripMoreGroupOrganize.
  ///
  /// In en, this message translates to:
  /// **'Organise'**
  String get tripMoreGroupOrganize;

  /// No description provided for @tripMoreGroupTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tripMoreGroupTools;

  /// No description provided for @tripMoreGroupTrip.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get tripMoreGroupTrip;

  /// No description provided for @tripTravellerQuizSaveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to save. Please try again.'**
  String get tripTravellerQuizSaveError;

  /// No description provided for @tripTravellerQuizUnsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get tripTravellerQuizUnsavedTitle;

  /// No description provided for @tripTravellerQuizUnsavedBody.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving your answers?'**
  String get tripTravellerQuizUnsavedBody;

  /// No description provided for @tripTravellerQuizStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get tripTravellerQuizStay;

  /// No description provided for @tripTravellerQuizLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get tripTravellerQuizLeave;

  /// No description provided for @tripTravellerQuizYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get tripTravellerQuizYes;

  /// No description provided for @tripTravellerQuizNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get tripTravellerQuizNo;

  /// No description provided for @tripTravellerQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'My questionnaire'**
  String get tripTravellerQuizTitle;

  /// No description provided for @tripTravellerQuizLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load trip information.'**
  String get tripTravellerQuizLoadError;

  /// No description provided for @tripTravellerQuizNotMember.
  ///
  /// In en, this message translates to:
  /// **'You are not an active member of this trip.'**
  String get tripTravellerQuizNotMember;

  /// No description provided for @tripTravellerQuizHeading.
  ///
  /// In en, this message translates to:
  /// **'Plan your journey'**
  String get tripTravellerQuizHeading;

  /// No description provided for @tripTravellerQuizIntro.
  ///
  /// In en, this message translates to:
  /// **'Three simple questions to help you plan with your fellow travelers.'**
  String get tripTravellerQuizIntro;

  /// No description provided for @tripTravellerQuizQuestionInternet.
  ///
  /// In en, this message translates to:
  /// **'Will you have Internet access or an eSIM?'**
  String get tripTravellerQuizQuestionInternet;

  /// No description provided for @tripTravellerQuizQuestionChecked.
  ///
  /// In en, this message translates to:
  /// **'Will you bring checked baggage?'**
  String get tripTravellerQuizQuestionChecked;

  /// No description provided for @tripTravellerQuizQuestionCabin.
  ///
  /// In en, this message translates to:
  /// **'Will you bring 10 kg cabin baggage?'**
  String get tripTravellerQuizQuestionCabin;

  /// No description provided for @tripTravellerQuizSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get tripTravellerQuizSaving;

  /// No description provided for @tripTravellerQuizSave.
  ///
  /// In en, this message translates to:
  /// **'Save and exit'**
  String get tripTravellerQuizSave;

  /// No description provided for @tripTravellerQuizBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get tripTravellerQuizBack;

  /// No description provided for @uiShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get uiShowPassword;

  /// No description provided for @uiHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get uiHidePassword;

  /// No description provided for @uiClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get uiClear;

  /// No description provided for @bucketGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'From the bucket list'**
  String get bucketGroupTitle;

  /// No description provided for @bucketGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Bucket list ideas that fit this section: turn them into items to add details. The idea stays as it is.'**
  String get bucketGroupHint;

  /// No description provided for @bucketTransform.
  ///
  /// In en, this message translates to:
  /// **'Turn into...'**
  String get bucketTransform;

  /// No description provided for @bucketTransformRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Turn into a restaurant'**
  String get bucketTransformRestaurant;

  /// No description provided for @bucketTransformPlace.
  ///
  /// In en, this message translates to:
  /// **'Turn into a place'**
  String get bucketTransformPlace;

  /// No description provided for @bucketInRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Already in Restaurants'**
  String get bucketInRestaurants;

  /// No description provided for @bucketInPlaces.
  ///
  /// In en, this message translates to:
  /// **'Already in Saved places'**
  String get bucketInPlaces;

  /// No description provided for @bucketGoTo.
  ///
  /// In en, this message translates to:
  /// **'Go to...'**
  String get bucketGoTo;

  /// No description provided for @checklistAddToShopping.
  ///
  /// In en, this message translates to:
  /// **'Add to Shopping'**
  String get checklistAddToShopping;

  /// No description provided for @checklistInShopping.
  ///
  /// In en, this message translates to:
  /// **'In Shopping'**
  String get checklistInShopping;

  /// No description provided for @mascotTipOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get mascotTipOk;

  /// No description provided for @mapProblemKey.
  ///
  /// In en, this message translates to:
  /// **'The map does not open: Google did not accept the request from this address. The rest of the trip works; Directions still opens Google Maps.'**
  String get mapProblemKey;

  /// No description provided for @mapProblemLoad.
  ///
  /// In en, this message translates to:
  /// **'The map did not load. Check your connection and tap Retry.'**
  String get mapProblemLoad;

  /// No description provided for @votoSemantics.
  ///
  /// In en, this message translates to:
  /// **'Priority {level}'**
  String votoSemantics(String level);

  /// No description provided for @listSlowLoading.
  ///
  /// In en, this message translates to:
  /// **'This is taking longer than usual. Check your connection: the list will arrive as soon as possible.'**
  String get listSlowLoading;

  /// No description provided for @welcomeTitle1.
  ///
  /// In en, this message translates to:
  /// **'Hi, I am Hikari'**
  String get welcomeTitle1;

  /// No description provided for @welcomeBody1.
  ///
  /// In en, this message translates to:
  /// **'I will keep you company on your trip: here you write, organise and find everything in one place.'**
  String get welcomeBody1;

  /// No description provided for @welcomeTitle2.
  ///
  /// In en, this message translates to:
  /// **'First, create the trip'**
  String get welcomeTitle2;

  /// No description provided for @welcomeBody2.
  ///
  /// In en, this message translates to:
  /// **'In Trips tap \"New trip\": name, dates and destination. You can add the rest whenever you like.'**
  String get welcomeBody2;

  /// No description provided for @welcomeTitle3.
  ///
  /// In en, this message translates to:
  /// **'Before, During, After'**
  String get welcomeTitle3;

  /// No description provided for @welcomeBody3.
  ///
  /// In en, this message translates to:
  /// **'The trip Home changes with the dates: before it helps you get ready, during it shows the day, after it gathers your memories.'**
  String get welcomeBody3;

  /// No description provided for @welcomeTitle4.
  ///
  /// In en, this message translates to:
  /// **'Expenses and Balances'**
  String get welcomeTitle4;

  /// No description provided for @welcomeBody4.
  ///
  /// In en, this message translates to:
  /// **'Note group and personal expenses. In Balances you see who owes whom and record the reimbursements.'**
  String get welcomeBody4;

  /// No description provided for @welcomeTitle5.
  ///
  /// In en, this message translates to:
  /// **'All set'**
  String get welcomeTitle5;

  /// No description provided for @welcomeBody5.
  ///
  /// In en, this message translates to:
  /// **'If you have a doubt, Support has the frequently asked questions. Have a good trip!'**
  String get welcomeBody5;

  /// No description provided for @welcomeNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get welcomeNext;

  /// No description provided for @welcomeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get welcomeStart;

  /// No description provided for @welcomeSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get welcomeSkip;

  /// No description provided for @welcomeStep.
  ///
  /// In en, this message translates to:
  /// **'{step} of {total}'**
  String welcomeStep(int step, int total);

  /// No description provided for @tipHome.
  ///
  /// In en, this message translates to:
  /// **'Here you find the trip in progress or the next one, with what you need today. Tap a card to enter the trip.'**
  String get tipHome;

  /// No description provided for @tipTrips.
  ///
  /// In en, this message translates to:
  /// **'All your trips, split into in progress, upcoming and past. With New trip you create one in four steps.'**
  String get tipTrips;

  /// No description provided for @tipSettings.
  ///
  /// In en, this message translates to:
  /// **'Here you choose language, appearance and accessibility, and manage your account and privacy.'**
  String get tipSettings;

  /// No description provided for @tipTrip.
  ///
  /// In en, this message translates to:
  /// **'The trip Home changes with the dates: before it helps you prepare, during it shows the day, after it lets you look back.'**
  String get tipTrip;

  /// No description provided for @tipItinerary.
  ///
  /// In en, this message translates to:
  /// **'The trip day by day. Add stops from the other sections or write new ones, then put them in the right order.'**
  String get tipItinerary;

  /// No description provided for @tipBucketList.
  ///
  /// In en, this message translates to:
  /// **'The group\'s ideas: the people travelling with you can vote on them and the best ones go into the itinerary.'**
  String get tipBucketList;

  /// No description provided for @tipMore.
  ///
  /// In en, this message translates to:
  /// **'All the sections of the trip in one place: organise, tools and settings.'**
  String get tipMore;

  /// No description provided for @tipMap.
  ///
  /// In en, this message translates to:
  /// **'All the places of the trip on a map. Tap a pin for the details and the directions, which open in Google Maps.'**
  String get tipMap;

  /// No description provided for @tipExpenses.
  ///
  /// In en, this message translates to:
  /// **'Write down who paid for what: the app does the maths and tells you who owes whom, with as few refunds as possible.'**
  String get tipExpenses;

  /// No description provided for @tipRestaurants.
  ///
  /// In en, this message translates to:
  /// **'The places to eat, with opening hours and bookings. One tap and they go into the itinerary.'**
  String get tipRestaurants;

  /// No description provided for @tipHotels.
  ///
  /// In en, this message translates to:
  /// **'The stays of the trip, with check-in and check-out dates and the linked expense.'**
  String get tipHotels;

  /// No description provided for @tipShopping.
  ///
  /// In en, this message translates to:
  /// **'The things to buy. When you mark one as bought you can add the expense right away.'**
  String get tipShopping;

  /// No description provided for @tipConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert amounts between your currency and the local one, with the most common values ready.'**
  String get tipConvert;

  /// No description provided for @tipWeather.
  ///
  /// In en, this message translates to:
  /// **'The weather for the days of the trip, with the hours of the day.'**
  String get tipWeather;

  /// No description provided for @tipCountryInfo.
  ///
  /// In en, this message translates to:
  /// **'Useful information about the country, grouped by topic.'**
  String get tipCountryInfo;

  /// No description provided for @tipSearch.
  ///
  /// In en, this message translates to:
  /// **'Search the whole trip: notes, places, bookings, expenses and more.'**
  String get tipSearch;

  /// No description provided for @tipExport.
  ///
  /// In en, this message translates to:
  /// **'Prepare the trip PDF, the calendar file or the expense report. You choose what goes in.'**
  String get tipExport;

  /// No description provided for @tipCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add the trip dates to your calendar, choosing which categories to bring.'**
  String get tipCalendar;

  /// No description provided for @tipStats.
  ///
  /// In en, this message translates to:
  /// **'The trip in numbers: days, places, kilometres on foot and a summary of the expenses.'**
  String get tipStats;

  /// No description provided for @tipAudit.
  ///
  /// In en, this message translates to:
  /// **'Who did what in the trip, day by day.'**
  String get tipAudit;

  /// No description provided for @tipChecklists.
  ///
  /// In en, this message translates to:
  /// **'Lists to tick off, like the suitcase. You can start from a template.'**
  String get tipChecklists;

  /// No description provided for @tipTransport.
  ///
  /// In en, this message translates to:
  /// **'Flights, trains and transfers, with times and seats. Each leg can go into the itinerary.'**
  String get tipTransport;

  /// No description provided for @tipBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings with their codes. Paste a confirmation and the details fill in by themselves.'**
  String get tipBookings;

  /// No description provided for @tipSavedPlaces.
  ///
  /// In en, this message translates to:
  /// **'The collection of places that caught your eye: decide later whether to put them in the itinerary.'**
  String get tipSavedPlaces;

  /// No description provided for @tipMemories.
  ///
  /// In en, this message translates to:
  /// **'The trip diary: write how the day went and link the photos.'**
  String get tipMemories;

  /// No description provided for @tipNotes.
  ///
  /// In en, this message translates to:
  /// **'The trip notes. With the + choose an empty note or start from a template.'**
  String get tipNotes;

  /// No description provided for @appearanceHikariTips.
  ///
  /// In en, this message translates to:
  /// **'Hikari\'s tips'**
  String get appearanceHikariTips;

  /// No description provided for @appearanceHikariTipsSummary.
  ///
  /// In en, this message translates to:
  /// **'Short tips, shown once'**
  String get appearanceHikariTipsSummary;

  /// No description provided for @appearanceHikariTipsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset the tips'**
  String get appearanceHikariTipsReset;

  /// No description provided for @appearanceHikariTipsResetDone.
  ///
  /// In en, this message translates to:
  /// **'Tips reset'**
  String get appearanceHikariTipsResetDone;

  /// No description provided for @mascotLabel.
  ///
  /// In en, this message translates to:
  /// **'Hikari'**
  String get mascotLabel;

  /// No description provided for @mascotNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get mascotNext;

  /// No description provided for @uiErrorCode.
  ///
  /// In en, this message translates to:
  /// **'Code: {code}'**
  String uiErrorCode(String code);

  /// No description provided for @uiErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get uiErrorRetry;

  /// No description provided for @uiErrorDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get uiErrorDetails;

  /// No description provided for @tripsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'I can\'t load your trips. Please try again shortly.'**
  String get tripsLoadFailed;

  /// No description provided for @updateNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'New version available'**
  String get updateNoticeTitle;

  /// No description provided for @updateNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'A newer version of Amaterasu Trip is out. Reload the page to use it: everything you saved stays as it is.'**
  String get updateNoticeBody;

  /// No description provided for @updateNoticeReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get updateNoticeReload;

  /// No description provided for @updateNoticeLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateNoticeLater;

  /// No description provided for @budgetYourBalance.
  ///
  /// In en, this message translates to:
  /// **'Your finances'**
  String get budgetYourBalance;

  /// No description provided for @budgetRevisionApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get budgetRevisionApprove;

  /// No description provided for @budgetRevisionApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get budgetRevisionApproved;

  /// No description provided for @budgetRevisionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get budgetRevisionCancel;

  /// No description provided for @budgetRevisionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get budgetRevisionEdit;

  /// No description provided for @budgetRevisionInfo.
  ///
  /// In en, this message translates to:
  /// **'Financial changes must be approved by affected travelers before taking effect.'**
  String get budgetRevisionInfo;

  /// No description provided for @budgetRevisionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check amounts, shares and payment status for consistency.'**
  String get budgetRevisionInvalid;

  /// No description provided for @budgetRevisionLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load proposed changes.'**
  String get budgetRevisionLoadError;

  /// No description provided for @budgetRevisionLocked.
  ///
  /// In en, this message translates to:
  /// **'This expense has recorded reimbursements. Financial revisions are locked to preserve history.'**
  String get budgetRevisionLocked;

  /// No description provided for @budgetRevisionOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get budgetRevisionOutstanding;

  /// No description provided for @budgetRevisionPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get budgetRevisionPaid;

  /// No description provided for @budgetRevisionPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Supplier payment status'**
  String get budgetRevisionPaymentStatus;

  /// No description provided for @budgetRevisionPending.
  ///
  /// In en, this message translates to:
  /// **'Change awaiting approval'**
  String get budgetRevisionPending;

  /// No description provided for @budgetRevisionPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get budgetRevisionPlanned;

  /// No description provided for @budgetRevisionPropose.
  ///
  /// In en, this message translates to:
  /// **'Propose changes'**
  String get budgetRevisionPropose;

  /// No description provided for @budgetRevisionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get budgetRevisionReject;

  /// No description provided for @budgetRevisionSection.
  ///
  /// In en, this message translates to:
  /// **'Changes and approvals'**
  String get budgetRevisionSection;

  /// No description provided for @budgetRevisionSent.
  ///
  /// In en, this message translates to:
  /// **'Request recorded. The status will update after approval.'**
  String get budgetRevisionSent;

  /// No description provided for @budgetRevisionShares.
  ///
  /// In en, this message translates to:
  /// **'Individual shares'**
  String get budgetRevisionShares;

  /// No description provided for @budgetRevisionTotal.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get budgetRevisionTotal;

  /// No description provided for @budgetRevisionWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get budgetRevisionWaiting;

  /// No description provided for @budgetMultiPayerHeading.
  ///
  /// In en, this message translates to:
  /// **'Who actually paid the supplier'**
  String get budgetMultiPayerHeading;

  /// No description provided for @budgetMultiPayerApproval.
  ///
  /// In en, this message translates to:
  /// **'Every affected traveler, including each named payer, must approve the change.'**
  String get budgetMultiPayerApproval;

  /// No description provided for @b6Group.
  ///
  /// In en, this message translates to:
  /// **'Group expenses'**
  String get b6Group;

  /// No description provided for @b6Personal.
  ///
  /// In en, this message translates to:
  /// **'My personal expenses'**
  String get b6Personal;

  /// No description provided for @b6GroupByCategory.
  ///
  /// In en, this message translates to:
  /// **'Group expenses by category'**
  String get b6GroupByCategory;

  /// No description provided for @b6PersonalByCategory.
  ///
  /// In en, this message translates to:
  /// **'My expenses by category'**
  String get b6PersonalByCategory;

  /// No description provided for @b6Category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get b6Category;

  /// No description provided for @b6CreateCategory.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get b6CreateCategory;

  /// No description provided for @b6EditCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get b6EditCategory;

  /// No description provided for @b6CategoryName.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get b6CategoryName;

  /// No description provided for @b6LoadingError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load summary.'**
  String get b6LoadingError;

  /// No description provided for @b6PersonalTotal.
  ///
  /// In en, this message translates to:
  /// **'My expense total'**
  String get b6PersonalTotal;

  /// No description provided for @b6GroupTotal.
  ///
  /// In en, this message translates to:
  /// **'Group total'**
  String get b6GroupTotal;

  /// No description provided for @b6PartialTotal.
  ///
  /// In en, this message translates to:
  /// **'Partial total: some currencies are unavailable.'**
  String get b6PartialTotal;

  /// No description provided for @b6ExpenseCount.
  ///
  /// In en, this message translates to:
  /// **'Expense count'**
  String get b6ExpenseCount;

  /// No description provided for @b6MyShare.
  ///
  /// In en, this message translates to:
  /// **'My share'**
  String get b6MyShare;

  /// No description provided for @b6LatestExpense.
  ///
  /// In en, this message translates to:
  /// **'Latest expense'**
  String get b6LatestExpense;

  /// No description provided for @b6PaidToSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Paid to suppliers'**
  String get b6PaidToSuppliers;

  /// No description provided for @b6OutstandingSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Still to pay'**
  String get b6OutstandingSuppliers;

  /// No description provided for @b6NoExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses available for the chart.'**
  String get b6NoExpenses;

  /// No description provided for @b6RateSource.
  ///
  /// In en, this message translates to:
  /// **'FX observations and sources:'**
  String get b6RateSource;

  /// No description provided for @b6RateSourceCount.
  ///
  /// In en, this message translates to:
  /// **'Source and date of the applied rates ({count}): tap to see them'**
  String b6RateSourceCount(int count);

  /// No description provided for @b6RateDoesNotChangeDebts.
  ///
  /// In en, this message translates to:
  /// **'FX is for information only: shares, debts and repayments remain in the original currency.'**
  String get b6RateDoesNotChangeDebts;

  /// No description provided for @b6MissingRate.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate unavailable. Amounts excluded, no invented values:'**
  String get b6MissingRate;

  /// No description provided for @b6ExcludedCount.
  ///
  /// In en, this message translates to:
  /// **'expenses not converted.'**
  String get b6ExcludedCount;

  /// No description provided for @b6ManualRate.
  ///
  /// In en, this message translates to:
  /// **'Correct rate manually'**
  String get b6ManualRate;

  /// No description provided for @b6RateValue.
  ///
  /// In en, this message translates to:
  /// **'Rate (target units per 1 original unit)'**
  String get b6RateValue;

  /// No description provided for @b6RateReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for correction (required)'**
  String get b6RateReason;

  /// No description provided for @b6InvalidRate.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive rate and a reason.'**
  String get b6InvalidRate;

  /// No description provided for @b6Cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get b6Cancel;

  /// No description provided for @b6Save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get b6Save;

  /// No description provided for @b86FormerTraveler.
  ///
  /// In en, this message translates to:
  /// **'Former traveler'**
  String get b86FormerTraveler;

  /// No description provided for @b86ReadOnlyFormer.
  ///
  /// In en, this message translates to:
  /// **'Former traveler: this debt is read-only'**
  String get b86ReadOnlyFormer;

  /// No description provided for @b86CloseDebt.
  ///
  /// In en, this message translates to:
  /// **'Close debt'**
  String get b86CloseDebt;

  /// No description provided for @b86CloseDebtTitle.
  ///
  /// In en, this message translates to:
  /// **'Close a former traveler\'s debt'**
  String get b86CloseDebtTitle;

  /// No description provided for @b86CloseDebtExplain.
  ///
  /// In en, this message translates to:
  /// **'The original debt stays in the history. Who closed it, when and why will be recorded.'**
  String get b86CloseDebtExplain;

  /// No description provided for @b86CloseDebtReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (required)'**
  String get b86CloseDebtReason;

  /// No description provided for @b86CloseDebtInvalid.
  ///
  /// In en, this message translates to:
  /// **'Write a reason of at least 3 characters.'**
  String get b86CloseDebtInvalid;

  /// No description provided for @b86Closed.
  ///
  /// In en, this message translates to:
  /// **'Closed (former traveler)'**
  String get b86Closed;

  /// No description provided for @b86ClosedBy.
  ///
  /// In en, this message translates to:
  /// **'Closed by {name}'**
  String b86ClosedBy(String name);

  /// No description provided for @b86Reason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String b86Reason(String reason);

  /// No description provided for @b86ExpenseHistory.
  ///
  /// In en, this message translates to:
  /// **'Expense history'**
  String get b86ExpenseHistory;

  /// No description provided for @b86HistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No operations recorded.'**
  String get b86HistoryEmpty;

  /// No description provided for @b86HistoryError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the history.'**
  String get b86HistoryError;

  /// No description provided for @b86HistoryVisibility.
  ///
  /// In en, this message translates to:
  /// **'Only travelers who take part in an expense see its operations. Private expenses are visible only to you.'**
  String get b86HistoryVisibility;

  /// No description provided for @b86EvCreated.
  ///
  /// In en, this message translates to:
  /// **'{actor} created the expense'**
  String b86EvCreated(String actor);

  /// No description provided for @b86EvRevised.
  ///
  /// In en, this message translates to:
  /// **'{actor} applied revision #{version}'**
  String b86EvRevised(String actor, String version);

  /// No description provided for @b86EvRefundRequested.
  ///
  /// In en, this message translates to:
  /// **'{actor} reported a reimbursement to {other}'**
  String b86EvRefundRequested(String actor, String other);

  /// No description provided for @b86EvRefundConfirmed.
  ///
  /// In en, this message translates to:
  /// **'{actor} confirmed the reimbursement from {other}'**
  String b86EvRefundConfirmed(String actor, String other);

  /// No description provided for @b86EvRefundRejected.
  ///
  /// In en, this message translates to:
  /// **'{actor} rejected the reimbursement from {other}'**
  String b86EvRefundRejected(String actor, String other);

  /// No description provided for @b86EvDebtClosed.
  ///
  /// In en, this message translates to:
  /// **'{actor} closed the debt of {other}'**
  String b86EvDebtClosed(String actor, String other);

  /// No description provided for @b86EvCancelRequested.
  ///
  /// In en, this message translates to:
  /// **'{actor} asked to cancel the expense'**
  String b86EvCancelRequested(String actor);

  /// No description provided for @b86EvCancelApproved.
  ///
  /// In en, this message translates to:
  /// **'{actor} approved the cancellation'**
  String b86EvCancelApproved(String actor);

  /// No description provided for @b86EvCancelRejected.
  ///
  /// In en, this message translates to:
  /// **'{actor} rejected the cancellation'**
  String b86EvCancelRejected(String actor);

  /// No description provided for @b86EvCancelled.
  ///
  /// In en, this message translates to:
  /// **'Expense cancelled by {actor}'**
  String b86EvCancelled(String actor);

  /// No description provided for @b86EvRateChanged.
  ///
  /// In en, this message translates to:
  /// **'{actor} corrected the exchange rate ({rate})'**
  String b86EvRateChanged(String actor, String rate);

  /// No description provided for @b86EvUnknown.
  ///
  /// In en, this message translates to:
  /// **'Operation recorded'**
  String get b86EvUnknown;

  /// No description provided for @b86PrivateTag.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get b86PrivateTag;

  /// No description provided for @b86UnknownTime.
  ///
  /// In en, this message translates to:
  /// **'Date unavailable'**
  String get b86UnknownTime;

  /// No description provided for @b85CategoryChart.
  ///
  /// In en, this message translates to:
  /// **'Breakdown by category'**
  String get b85CategoryChart;

  /// No description provided for @b85TrendChart.
  ///
  /// In en, this message translates to:
  /// **'Spending over time'**
  String get b85TrendChart;

  /// No description provided for @b85TrendByDay.
  ///
  /// In en, this message translates to:
  /// **'Total per day'**
  String get b85TrendByDay;

  /// No description provided for @b85TrendByMonth.
  ///
  /// In en, this message translates to:
  /// **'Total per month'**
  String get b85TrendByMonth;

  /// No description provided for @b85ChartsExcludeMissingRates.
  ///
  /// In en, this message translates to:
  /// **'Charts do not include expenses without an exchange rate.'**
  String get b85ChartsExcludeMissingRates;

  /// No description provided for @b85ChartSemantics.
  ///
  /// In en, this message translates to:
  /// **'Chart: {description}'**
  String b85ChartSemantics(String description);

  /// No description provided for @btAmountOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get btAmountOriginal;

  /// No description provided for @btAmountAutomaticExchangeRate.
  ///
  /// In en, this message translates to:
  /// **'Automatic exchange rate'**
  String get btAmountAutomaticExchangeRate;

  /// No description provided for @btAmountEstimatedExchangeRate.
  ///
  /// In en, this message translates to:
  /// **'Estimated rate'**
  String get btAmountEstimatedExchangeRate;

  /// No description provided for @btAmountEstimatedInfo.
  ///
  /// In en, this message translates to:
  /// **'The expense is in a future date: the latest available rate is used. When the date arrives, the rate of that day is locked.'**
  String get btAmountEstimatedInfo;

  /// No description provided for @budgetKindPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get budgetKindPersonal;

  /// No description provided for @budgetKindGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get budgetKindGroup;

  /// No description provided for @sectionsExpensePersonalCreated.
  ///
  /// In en, this message translates to:
  /// **'Personal expense created and linked (only you can see it).'**
  String get sectionsExpensePersonalCreated;

  /// No description provided for @sectionsExpensePickAnyTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose an expense'**
  String get sectionsExpensePickAnyTitle;

  /// No description provided for @sectionsExpensePersonalLinked.
  ///
  /// In en, this message translates to:
  /// **'Personal expense linked (only you can see it).'**
  String get sectionsExpensePersonalLinked;

  /// No description provided for @sectionsExpensePersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal expense: {title}'**
  String sectionsExpensePersonalTitle(String title);

  /// No description provided for @btAmountConverting.
  ///
  /// In en, this message translates to:
  /// **'Converting'**
  String get btAmountConverting;

  /// No description provided for @btAmountExchangeRateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate unavailable'**
  String get btAmountExchangeRateUnavailable;

  /// No description provided for @btDashMyAdvances.
  ///
  /// In en, this message translates to:
  /// **'I paid'**
  String get btDashMyAdvances;

  /// No description provided for @btCatAccommodation.
  ///
  /// In en, this message translates to:
  /// **'Accommodation'**
  String get btCatAccommodation;

  /// No description provided for @btCatFoodDrinks.
  ///
  /// In en, this message translates to:
  /// **'Food & drinks'**
  String get btCatFoodDrinks;

  /// No description provided for @btCatTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get btCatTransport;

  /// No description provided for @btCatActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get btCatActivities;

  /// No description provided for @btCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get btCatOther;

  /// No description provided for @btHistHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'History unavailable'**
  String get btHistHistoryUnavailable;

  /// No description provided for @btHistShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get btHistShare;

  /// No description provided for @btHistAdvance.
  ///
  /// In en, this message translates to:
  /// **'Advance'**
  String get btHistAdvance;

  /// No description provided for @btHistAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get btHistAccount;

  /// No description provided for @btHistRevision.
  ///
  /// In en, this message translates to:
  /// **'Revision'**
  String get btHistRevision;

  /// No description provided for @btMethodsCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get btMethodsCash;

  /// No description provided for @btMethodsCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get btMethodsCard;

  /// No description provided for @btMethodsBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get btMethodsBankTransfer;

  /// No description provided for @btMethodsOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get btMethodsOther;

  /// No description provided for @btMethodsPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get btMethodsPaymentMethods;

  /// No description provided for @btMethodsRecordHowYouPaid.
  ///
  /// In en, this message translates to:
  /// **'Record how you paid, using multiple methods if needed.'**
  String get btMethodsRecordHowYouPaid;

  /// No description provided for @btMethodsMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get btMethodsMethod;

  /// No description provided for @btMethodsAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get btMethodsAmountPaid;

  /// No description provided for @btMethodsAccountCurrencyEG.
  ///
  /// In en, this message translates to:
  /// **'Account currency (e.g. EUR)'**
  String get btMethodsAccountCurrencyEG;

  /// No description provided for @btMethodsActualAccountDebitIf.
  ///
  /// In en, this message translates to:
  /// **'Actual account debit, if known'**
  String get btMethodsActualAccountDebitIf;

  /// No description provided for @btMethodsMethodDescription.
  ///
  /// In en, this message translates to:
  /// **'Method description'**
  String get btMethodsMethodDescription;

  /// No description provided for @btActionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get btActionRemove;

  /// No description provided for @btMethodsAddMethod.
  ///
  /// In en, this message translates to:
  /// **'Add method'**
  String get btMethodsAddMethod;

  /// No description provided for @btControlsRequestRecorded.
  ///
  /// In en, this message translates to:
  /// **'Request recorded.'**
  String get btControlsRequestRecorded;

  /// No description provided for @btControlsConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm action'**
  String get btControlsConfirmAction;

  /// No description provided for @btControlsTheExpenseWillBe.
  ///
  /// In en, this message translates to:
  /// **'The expense will be cancelled only after required approvals. History is preserved.'**
  String get btControlsTheExpenseWillBe;

  /// No description provided for @btActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get btActionCancel;

  /// No description provided for @btActionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get btActionConfirm;

  /// No description provided for @btControlsCancelledExpenseHistoryRetained.
  ///
  /// In en, this message translates to:
  /// **'Cancelled expense · history retained'**
  String get btControlsCancelledExpenseHistoryRetained;

  /// No description provided for @btControlsExpenseManagement.
  ///
  /// In en, this message translates to:
  /// **'Expense management'**
  String get btControlsExpenseManagement;

  /// No description provided for @btControlsCancelPersonalExpense.
  ///
  /// In en, this message translates to:
  /// **'Cancel personal expense'**
  String get btControlsCancelPersonalExpense;

  /// No description provided for @btControlsProposeCancellation.
  ///
  /// In en, this message translates to:
  /// **'Propose cancellation'**
  String get btControlsProposeCancellation;

  /// No description provided for @btControlsPendingCancellation.
  ///
  /// In en, this message translates to:
  /// **'Pending cancellation: {value1}/{value2}'**
  String btControlsPendingCancellation(Object value1, Object value2);

  /// No description provided for @btActionReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get btActionReject;

  /// No description provided for @btControlsApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get btControlsApprove;

  /// No description provided for @btListPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get btListPaid;

  /// No description provided for @btStatusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get btStatusPlanned;

  /// No description provided for @btStatusOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get btStatusOutstanding;

  /// No description provided for @btListStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Status unavailable'**
  String get btListStatusUnavailable;

  /// No description provided for @btUnableToLoadExpenses.
  ///
  /// In en, this message translates to:
  /// **'Unable to load expenses.'**
  String get btUnableToLoadExpenses;

  /// No description provided for @btListNoExpensesToDisplay.
  ///
  /// In en, this message translates to:
  /// **'No expenses to display.'**
  String get btListNoExpensesToDisplay;

  /// No description provided for @btUntitledExpense.
  ///
  /// In en, this message translates to:
  /// **'Untitled expense'**
  String get btUntitledExpense;

  /// No description provided for @btListTravelers.
  ///
  /// In en, this message translates to:
  /// **'{value1, plural, =1{1 traveler} other{{value1} travelers}}'**
  String btListTravelers(int value1);

  /// No description provided for @btDetailsFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get btDetailsFood;

  /// No description provided for @btStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get btStatusPaid;

  /// No description provided for @btDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get btDetailsUnavailable;

  /// No description provided for @btDetailsNoAmountsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No amounts recorded.'**
  String get btDetailsNoAmountsRecorded;

  /// No description provided for @btDetailsNameUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Name unavailable'**
  String get btDetailsNameUnavailable;

  /// No description provided for @btDetailsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get btDetailsLoading;

  /// No description provided for @btDetailsExpenseDetails.
  ///
  /// In en, this message translates to:
  /// **'Expense details'**
  String get btDetailsExpenseDetails;

  /// No description provided for @btDetailsAdjustRate.
  ///
  /// In en, this message translates to:
  /// **'Adjust rate {originalCurrency}/{target}'**
  String btDetailsAdjustRate(Object originalCurrency, Object target);

  /// No description provided for @btDetailsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get btDetailsAccount;

  /// No description provided for @btDetailsNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get btDetailsNotes;

  /// No description provided for @btDetailsManageExpense.
  ///
  /// In en, this message translates to:
  /// **'Manage expense'**
  String get btDetailsManageExpense;

  /// No description provided for @btRefundsOperationRecorded.
  ///
  /// In en, this message translates to:
  /// **'Operation recorded.'**
  String get btRefundsOperationRecorded;

  /// No description provided for @btRefundsReportReimbursement.
  ///
  /// In en, this message translates to:
  /// **'Report reimbursement'**
  String get btRefundsReportReimbursement;

  /// No description provided for @btRefundsReimbursementTo.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement to {creditorName}'**
  String btRefundsReimbursementTo(Object creditorName);

  /// No description provided for @btRefundsMaximumReimbursable.
  ///
  /// In en, this message translates to:
  /// **'Maximum reimbursable'**
  String get btRefundsMaximumReimbursable;

  /// No description provided for @btRefundsRecordHowYouReimbursed.
  ///
  /// In en, this message translates to:
  /// **'Record how you reimbursed in {currency}. The recipient must confirm.'**
  String btRefundsRecordHowYouReimbursed(Object currency);

  /// No description provided for @btRefundsDeclaredTotal.
  ///
  /// In en, this message translates to:
  /// **'Declared total'**
  String get btRefundsDeclaredTotal;

  /// No description provided for @btRefundsAddValidMethodsThe.
  ///
  /// In en, this message translates to:
  /// **'Add valid methods. The total must be positive and within the maximum.'**
  String get btRefundsAddValidMethodsThe;

  /// No description provided for @btRefundsSubmitRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get btRefundsSubmitRequest;

  /// No description provided for @btRefundsReimbursementMethodNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement method not recorded'**
  String get btRefundsReimbursementMethodNotRecorded;

  /// No description provided for @btRefundsDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Details unavailable'**
  String get btRefundsDetailsUnavailable;

  /// No description provided for @btRefundsDeclaredMethods.
  ///
  /// In en, this message translates to:
  /// **'Declared methods'**
  String get btRefundsDeclaredMethods;

  /// No description provided for @btRefundsDebtsBetweenTravelersBecome.
  ///
  /// In en, this message translates to:
  /// **'Debts between travelers become final only once the supplier has been paid.'**
  String get btRefundsDebtsBetweenTravelersBecome;

  /// No description provided for @btRefundsUnableToLoadTraveler.
  ///
  /// In en, this message translates to:
  /// **'Unable to load traveler names.'**
  String get btRefundsUnableToLoadTraveler;

  /// No description provided for @btRefundsUnableToLoadReimbursements.
  ///
  /// In en, this message translates to:
  /// **'Unable to load reimbursements.'**
  String get btRefundsUnableToLoadReimbursements;

  /// No description provided for @btRefundsDebtsAndReimbursements.
  ///
  /// In en, this message translates to:
  /// **'Debts and reimbursements'**
  String get btRefundsDebtsAndReimbursements;

  /// No description provided for @btRefundsWhoOwesMoneyCan.
  ///
  /// In en, this message translates to:
  /// **'Who owes money can report a reimbursement. Who should receive it must confirm it.'**
  String get btRefundsWhoOwesMoneyCan;

  /// No description provided for @btRefundsRequestsWaitingForYour.
  ///
  /// In en, this message translates to:
  /// **'Requests waiting for your confirmation'**
  String get btRefundsRequestsWaitingForYour;

  /// No description provided for @btRefundsRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get btRefundsRequested;

  /// No description provided for @btRefundsDecision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get btRefundsDecision;

  /// No description provided for @btRefundsDecidedBy.
  ///
  /// In en, this message translates to:
  /// **'Decided by'**
  String get btRefundsDecidedBy;

  /// No description provided for @btRefundsOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get btRefundsOutstanding;

  /// No description provided for @btRefundsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get btRefundsConfirmed;

  /// No description provided for @btRefundsPendingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Pending confirmation'**
  String get btRefundsPendingConfirmation;

  /// No description provided for @btRefundsReportAReimbursement.
  ///
  /// In en, this message translates to:
  /// **'Report a reimbursement'**
  String get btRefundsReportAReimbursement;

  /// No description provided for @btRefundsReimbursementHistory.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement history'**
  String get btRefundsReimbursementHistory;

  /// No description provided for @btRefundsRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get btRefundsRejected;

  /// No description provided for @btRefundsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get btRefundsPending;

  /// No description provided for @btPersonalEn.
  ///
  /// In en, this message translates to:
  /// **'en'**
  String get btPersonalEn;

  /// No description provided for @btPersonalBudgetCurrency.
  ///
  /// In en, this message translates to:
  /// **'Budget currency'**
  String get btPersonalBudgetCurrency;

  /// No description provided for @btSearchCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Search currencies'**
  String get btSearchCurrencies;

  /// No description provided for @btNoCurrenciesFound.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get btNoCurrenciesFound;

  /// No description provided for @btPersonalFirestoreDeniedTheWrite.
  ///
  /// In en, this message translates to:
  /// **'Firestore denied the write. B7 rules must be deployed to the Firebase project in use.'**
  String get btPersonalFirestoreDeniedTheWrite;

  /// No description provided for @btPersonalInvalidAmountOrCurrency.
  ///
  /// In en, this message translates to:
  /// **'Invalid amount or currency.'**
  String get btPersonalInvalidAmountOrCurrency;

  /// No description provided for @btPersonalOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed: {error}'**
  String btPersonalOperationFailed(Object error);

  /// No description provided for @btPersonalMyTravelBudget.
  ///
  /// In en, this message translates to:
  /// **'My travel budget'**
  String get btPersonalMyTravelBudget;

  /// No description provided for @btPersonalOnlyYouCanSee.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this budget. Exceeding it never blocks new expenses.'**
  String get btPersonalOnlyYouCanSee;

  /// No description provided for @btPersonalPlannedAmount.
  ///
  /// In en, this message translates to:
  /// **'Planned amount'**
  String get btPersonalPlannedAmount;

  /// No description provided for @btCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get btCurrencyLabel;

  /// No description provided for @btPersonalSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get btPersonalSave;

  /// No description provided for @btPersonalBudgetLoadError.
  ///
  /// In en, this message translates to:
  /// **'Budget load error.'**
  String get btPersonalBudgetLoadError;

  /// No description provided for @btPersonalSetAnOptionalPersonal.
  ///
  /// In en, this message translates to:
  /// **'Set an optional personal budget visible only to you.'**
  String get btPersonalSetAnOptionalPersonal;

  /// No description provided for @btPersonalSetBudget.
  ///
  /// In en, this message translates to:
  /// **'Set budget'**
  String get btPersonalSetBudget;

  /// No description provided for @btPersonalUnableToLoadPersonal.
  ///
  /// In en, this message translates to:
  /// **'Unable to load personal expenses.'**
  String get btPersonalUnableToLoadPersonal;

  /// No description provided for @btPersonalEditBudget.
  ///
  /// In en, this message translates to:
  /// **'Edit budget'**
  String get btPersonalEditBudget;

  /// No description provided for @btPersonalPlannedBudget.
  ///
  /// In en, this message translates to:
  /// **'Planned budget'**
  String get btPersonalPlannedBudget;

  /// No description provided for @btPersonalYourSharePaidAnd.
  ///
  /// In en, this message translates to:
  /// **'My share (paid and outstanding)'**
  String get btPersonalYourSharePaidAnd;

  /// No description provided for @btPersonalRemainingUnavailableAnAmount.
  ///
  /// In en, this message translates to:
  /// **'Remaining unavailable: an amount or exchange rate is missing.'**
  String get btPersonalRemainingUnavailableAnAmount;

  /// No description provided for @btPersonalOverBudget.
  ///
  /// In en, this message translates to:
  /// **'Over budget'**
  String get btPersonalOverBudget;

  /// No description provided for @btPersonalRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get btPersonalRemaining;

  /// No description provided for @btPersonalPlannedExpensesAreExcluded.
  ///
  /// In en, this message translates to:
  /// **'Planned expenses are excluded. Exceeding the budget never blocks expenses.'**
  String get btPersonalPlannedExpensesAreExcluded;

  /// No description provided for @btToolbarEn.
  ///
  /// In en, this message translates to:
  /// **'en'**
  String get btToolbarEn;

  /// No description provided for @btToolbarDisplayCurrency.
  ///
  /// In en, this message translates to:
  /// **'Display currency'**
  String get btToolbarDisplayCurrency;

  /// No description provided for @btToolbarAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get btToolbarAllCategories;

  /// No description provided for @btToolbarFiltersAndDisplay.
  ///
  /// In en, this message translates to:
  /// **'Filters and display'**
  String get btToolbarFiltersAndDisplay;

  /// No description provided for @btToolbarCustomizeHowYouView.
  ///
  /// In en, this message translates to:
  /// **'Customize how you view expenses.'**
  String get btToolbarCustomizeHowYouView;

  /// No description provided for @btToolbarOriginalAmountsRemainUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Original amounts remain unchanged.'**
  String get btToolbarOriginalAmountsRemainUnchanged;

  /// No description provided for @btToolbarSortExpenses.
  ///
  /// In en, this message translates to:
  /// **'Sort expenses'**
  String get btToolbarSortExpenses;

  /// No description provided for @btToolbarNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get btToolbarNewest;

  /// No description provided for @btToolbarOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get btToolbarOldest;

  /// No description provided for @btToolbarAmountAscending.
  ///
  /// In en, this message translates to:
  /// **'Amount ascending'**
  String get btToolbarAmountAscending;

  /// No description provided for @btToolbarAmountDescending.
  ///
  /// In en, this message translates to:
  /// **'Amount descending'**
  String get btToolbarAmountDescending;

  /// No description provided for @btCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get btCategoryLabel;

  /// No description provided for @btStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get btStatusLabel;

  /// No description provided for @btToolbarAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get btToolbarAllStatuses;

  /// No description provided for @btToolbarPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get btToolbarPeriod;

  /// No description provided for @btToolbarAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get btToolbarAnyTime;

  /// No description provided for @btToolbarLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get btToolbarLast30Days;

  /// No description provided for @btToolbarLast90Days.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get btToolbarLast90Days;

  /// No description provided for @btToolbarReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get btToolbarReset;

  /// No description provided for @btToolbarApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get btToolbarApply;

  /// No description provided for @btToolbarAmountsSortedWithinEach.
  ///
  /// In en, this message translates to:
  /// **'Amounts sorted within each original currency.'**
  String get btToolbarAmountsSortedWithinEach;

  /// No description provided for @btCreateEn.
  ///
  /// In en, this message translates to:
  /// **'en'**
  String get btCreateEn;

  /// No description provided for @btCreateExpenseCurrency.
  ///
  /// In en, this message translates to:
  /// **'Expense currency'**
  String get btCreateExpenseCurrency;

  /// No description provided for @btCreateYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get btCreateYou;

  /// No description provided for @btCreateTraveler.
  ///
  /// In en, this message translates to:
  /// **'Traveler'**
  String get btCreateTraveler;

  /// No description provided for @btCreatePaymentsExceedTotal.
  ///
  /// In en, this message translates to:
  /// **'Payments exceed total.'**
  String get btCreatePaymentsExceedTotal;

  /// No description provided for @btCreateSplitPreview.
  ///
  /// In en, this message translates to:
  /// **'Split preview'**
  String get btCreateSplitPreview;

  /// No description provided for @btCreateRecordedBy.
  ///
  /// In en, this message translates to:
  /// **'Recorded by'**
  String get btCreateRecordedBy;

  /// No description provided for @btCreateTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get btCreateTotal;

  /// No description provided for @btCreateDeclaredPayments.
  ///
  /// In en, this message translates to:
  /// **'Declared payments'**
  String get btCreateDeclaredPayments;

  /// No description provided for @btCreateRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get btCreateRemaining;

  /// No description provided for @btCreateCompleteTheAmountParticipants.
  ///
  /// In en, this message translates to:
  /// **'Complete the amount, participants and shares to see the preview.'**
  String get btCreateCompleteTheAmountParticipants;

  /// No description provided for @btCreateConfirmNewExpense.
  ///
  /// In en, this message translates to:
  /// **'Confirm new expense'**
  String get btCreateConfirmNewExpense;

  /// No description provided for @btCreateType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get btCreateType;

  /// No description provided for @btCreateShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get btCreateShared;

  /// No description provided for @btCreatePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get btCreatePersonal;

  /// No description provided for @btCreateKindAll.
  ///
  /// In en, this message translates to:
  /// **'With everyone'**
  String get btCreateKindAll;

  /// No description provided for @btCreateKindSome.
  ///
  /// In en, this message translates to:
  /// **'With some people'**
  String get btCreateKindSome;

  /// No description provided for @btCreateKindAdvance.
  ///
  /// In en, this message translates to:
  /// **'Paid for others'**
  String get btCreateKindAdvance;

  /// No description provided for @btCreateTotalToSplit.
  ///
  /// In en, this message translates to:
  /// **'Total to split'**
  String get btCreateTotalToSplit;

  /// No description provided for @btCreatePerPerson.
  ///
  /// In en, this message translates to:
  /// **'Per person'**
  String get btCreatePerPerson;

  /// No description provided for @btCreatePricePerPerson.
  ///
  /// In en, this message translates to:
  /// **'Price per person'**
  String get btCreatePricePerPerson;

  /// No description provided for @btCreateAllTravelers.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get btCreateAllTravelers;

  /// No description provided for @btCreateLinkOptional.
  ///
  /// In en, this message translates to:
  /// **'Link (optional)'**
  String get btCreateLinkOptional;

  /// No description provided for @btCreateLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'The link must start with http:// or https://.'**
  String get btCreateLinkInvalid;

  /// No description provided for @btDetailsSourceLinks.
  ///
  /// In en, this message translates to:
  /// **'Source and link'**
  String get btDetailsSourceLinks;

  /// No description provided for @btGoToStay.
  ///
  /// In en, this message translates to:
  /// **'Go to the stay'**
  String get btGoToStay;

  /// No description provided for @btGoToTransport.
  ///
  /// In en, this message translates to:
  /// **'Go to the transport'**
  String get btGoToTransport;

  /// No description provided for @btGoToReservation.
  ///
  /// In en, this message translates to:
  /// **'Go to the booking'**
  String get btGoToReservation;

  /// No description provided for @btGoToRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Go to the restaurant'**
  String get btGoToRestaurant;

  /// No description provided for @btGoToShopping.
  ///
  /// In en, this message translates to:
  /// **'Go to shopping'**
  String get btGoToShopping;

  /// No description provided for @btCreatePaymentsRecordedInThis.
  ///
  /// In en, this message translates to:
  /// **'Payments recorded in this version must have been made by you.'**
  String get btCreatePaymentsRecordedInThis;

  /// No description provided for @btCreateBackToEditing.
  ///
  /// In en, this message translates to:
  /// **'Back to editing'**
  String get btCreateBackToEditing;

  /// No description provided for @btCreateConfirmAndSave.
  ///
  /// In en, this message translates to:
  /// **'Confirm and save'**
  String get btCreateConfirmAndSave;

  /// No description provided for @btCreateNewExpense.
  ///
  /// In en, this message translates to:
  /// **'New expense'**
  String get btCreateNewExpense;

  /// No description provided for @btCreateEssentialDetails.
  ///
  /// In en, this message translates to:
  /// **'Essential details'**
  String get btCreateEssentialDetails;

  /// No description provided for @btCreateAmountsAndTravelers.
  ///
  /// In en, this message translates to:
  /// **'Amounts and travelers'**
  String get btCreateAmountsAndTravelers;

  /// No description provided for @btCreate1Details.
  ///
  /// In en, this message translates to:
  /// **'1. Details'**
  String get btCreate1Details;

  /// No description provided for @btCreate2Amounts.
  ///
  /// In en, this message translates to:
  /// **'2. Amounts'**
  String get btCreate2Amounts;

  /// No description provided for @btCreateEnterAnExpenseName.
  ///
  /// In en, this message translates to:
  /// **'Enter an expense name.'**
  String get btCreateEnterAnExpenseName;

  /// No description provided for @btCreateExpenseType.
  ///
  /// In en, this message translates to:
  /// **'Expense type'**
  String get btCreateExpenseType;

  /// No description provided for @btCreateChooseWhoCanSee.
  ///
  /// In en, this message translates to:
  /// **'Choose who can see this expense.'**
  String get btCreateChooseWhoCanSee;

  /// No description provided for @btCreateExpenseDetails.
  ///
  /// In en, this message translates to:
  /// **'Expense details'**
  String get btCreateExpenseDetails;

  /// No description provided for @btCreateExpenseName.
  ///
  /// In en, this message translates to:
  /// **'Expense name'**
  String get btCreateExpenseName;

  /// No description provided for @btCreateEGKyotoHotel.
  ///
  /// In en, this message translates to:
  /// **'E.g. Kyoto hotel'**
  String get btCreateEGKyotoHotel;

  /// No description provided for @btCreateExpenseDate.
  ///
  /// In en, this message translates to:
  /// **'Expense date'**
  String get btCreateExpenseDate;

  /// No description provided for @btCreateNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get btCreateNotesOptional;

  /// No description provided for @btCreateExpenseAmount.
  ///
  /// In en, this message translates to:
  /// **'Expense amount'**
  String get btCreateExpenseAmount;

  /// No description provided for @btCreateTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get btCreateTotalAmount;

  /// No description provided for @btCreateExpenseStatus.
  ///
  /// In en, this message translates to:
  /// **'Expense status'**
  String get btCreateExpenseStatus;

  /// No description provided for @btCreateSplitBetweenTravelers.
  ///
  /// In en, this message translates to:
  /// **'Split between travelers'**
  String get btCreateSplitBetweenTravelers;

  /// No description provided for @btCreateEqualShares.
  ///
  /// In en, this message translates to:
  /// **'Equal shares'**
  String get btCreateEqualShares;

  /// No description provided for @btCreateCustomShares.
  ///
  /// In en, this message translates to:
  /// **'Custom shares'**
  String get btCreateCustomShares;

  /// No description provided for @btCreateShare.
  ///
  /// In en, this message translates to:
  /// **'{value1} share'**
  String btCreateShare(Object value1);

  /// No description provided for @btCreateHowWasItPaid.
  ///
  /// In en, this message translates to:
  /// **'How was it paid?'**
  String get btCreateHowWasItPaid;

  /// No description provided for @btCreateRecordOnlyPaymentsYou.
  ///
  /// In en, this message translates to:
  /// **'Record only payments you actually made.'**
  String get btCreateRecordOnlyPaymentsYou;

  /// No description provided for @btCreateSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get btCreateSummary;

  /// No description provided for @btCreateBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get btCreateBack;

  /// No description provided for @btCreateContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get btCreateContinue;

  /// No description provided for @btCreateSaveExpense.
  ///
  /// In en, this message translates to:
  /// **'Save expense'**
  String get btCreateSaveExpense;

  /// No description provided for @btPageRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get btPageRefresh;

  /// No description provided for @btPageFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get btPageFilters;

  /// No description provided for @btPageUnableToLoadTrip.
  ///
  /// In en, this message translates to:
  /// **'Unable to load trip.'**
  String get btPageUnableToLoadTrip;

  /// No description provided for @btPageTripExpenseList.
  ///
  /// In en, this message translates to:
  /// **'Trip expense list'**
  String get btPageTripExpenseList;

  /// No description provided for @btPageShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get btPageShared;

  /// No description provided for @btPagePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get btPagePersonal;

  /// No description provided for @btPaidMarkAsPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get btPaidMarkAsPaid;

  /// No description provided for @btPaidIntro.
  ///
  /// In en, this message translates to:
  /// **'{name} paid you, even outside the app.'**
  String btPaidIntro(String name);

  /// No description provided for @btPaidRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining to settle: {amount}'**
  String btPaidRemaining(String amount);

  /// No description provided for @btPaidAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount received ({currency})'**
  String btPaidAmount(String currency);

  /// No description provided for @btPaidAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above zero and not above the remaining debt.'**
  String get btPaidAmountInvalid;

  /// No description provided for @btPaidDate.
  ///
  /// In en, this message translates to:
  /// **'Payment date'**
  String get btPaidDate;

  /// No description provided for @btPaidMethod.
  ///
  /// In en, this message translates to:
  /// **'Method (optional)'**
  String get btPaidMethod;

  /// No description provided for @btPaidMethodNone.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get btPaidMethodNone;

  /// No description provided for @btPaidMethodOther.
  ///
  /// In en, this message translates to:
  /// **'Which method?'**
  String get btPaidMethodOther;

  /// No description provided for @btPaidNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get btPaidNote;

  /// No description provided for @btPaidSave.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get btPaidSave;

  /// No description provided for @btPaidPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'There is a pending request'**
  String get btPaidPendingTitle;

  /// No description provided for @btPaidPendingBody.
  ///
  /// In en, this message translates to:
  /// **'{name} already reported a reimbursement of {amount}. Do you want to confirm that request?'**
  String btPaidPendingBody(String name, String amount);

  /// No description provided for @btPaidConfirmPending.
  ///
  /// In en, this message translates to:
  /// **'Confirm the request'**
  String get btPaidConfirmPending;

  /// No description provided for @btPaidRecordAnother.
  ///
  /// In en, this message translates to:
  /// **'Record another payment'**
  String get btPaidRecordAnother;

  /// No description provided for @btPaidRecordedBy.
  ///
  /// In en, this message translates to:
  /// **'Recorded by {name}'**
  String btPaidRecordedBy(String name);

  /// No description provided for @btPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String btPaidOn(String date);

  /// No description provided for @btPaidNoteText.
  ///
  /// In en, this message translates to:
  /// **'Note: {note}'**
  String btPaidNoteText(String note);

  /// No description provided for @btPaidVoided.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get btPaidVoided;

  /// No description provided for @btPaidVoidedBy.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by {name}'**
  String btPaidVoidedBy(String name);

  /// No description provided for @btPaidVoidAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel payment'**
  String get btPaidVoidAction;

  /// No description provided for @btPaidVoidTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel the recorded payment?'**
  String get btPaidVoidTitle;

  /// No description provided for @btPaidVoidBody.
  ///
  /// In en, this message translates to:
  /// **'The payment stays in the history as cancelled and no longer counts in the remaining debt.'**
  String get btPaidVoidBody;

  /// No description provided for @btPaidVoidReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (at least 3 characters)'**
  String get btPaidVoidReason;

  /// No description provided for @btPaidAmountTooHigh.
  ///
  /// In en, this message translates to:
  /// **'The amount exceeds the remaining debt: someone has just recorded another payment.'**
  String get btPaidAmountTooHigh;

  /// No description provided for @btPaidRequestExceeds.
  ///
  /// In en, this message translates to:
  /// **'This request exceeds the remaining debt after the recorded payments: reject it and ask the traveler for a new request.'**
  String get btPaidRequestExceeds;

  /// No description provided for @btPaidDebtClosed.
  ///
  /// In en, this message translates to:
  /// **'The debt has been closed: the payment can no longer be cancelled.'**
  String get btPaidDebtClosed;

  /// No description provided for @btHistPaymentDeclared.
  ///
  /// In en, this message translates to:
  /// **'{actor} recorded a payment from {other}'**
  String btHistPaymentDeclared(String actor, String other);

  /// No description provided for @btHistPaymentVoided.
  ///
  /// In en, this message translates to:
  /// **'{actor} cancelled the recorded payment from {other}'**
  String btHistPaymentVoided(String actor, String other);

  /// No description provided for @commonLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'The link is invalid.'**
  String get commonLinkInvalid;

  /// No description provided for @commonLinkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link. You can copy it and open it in your browser.'**
  String get commonLinkOpenFailed;

  /// No description provided for @commonUsefulLinks.
  ///
  /// In en, this message translates to:
  /// **'Useful links'**
  String get commonUsefulLinks;

  /// No description provided for @commonLinkNumber.
  ///
  /// In en, this message translates to:
  /// **'Link {number}'**
  String commonLinkNumber(int number);

  /// No description provided for @commonLinkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove link'**
  String get commonLinkRemove;

  /// No description provided for @commonLinkAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a link'**
  String get commonLinkAdd;

  /// No description provided for @tripMoreConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get tripMoreConvert;

  /// No description provided for @tripMoreConvertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Currencies, units, sizes and tip'**
  String get tripMoreConvertSubtitle;

  /// No description provided for @tripMoreWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get tripMoreWeather;

  /// No description provided for @tripMoreWeatherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Forecast, climate, air and what to wear'**
  String get tripMoreWeatherSubtitle;

  /// No description provided for @convertTitle.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get convertTitle;

  /// No description provided for @convertCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get convertCurrencies;

  /// No description provided for @convertAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get convertAmount;

  /// No description provided for @convertFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get convertFrom;

  /// No description provided for @convertTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get convertTo;

  /// No description provided for @convertSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get convertSwap;

  /// No description provided for @convertUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Rate not available now'**
  String get convertUnavailable;

  /// No description provided for @convertRateSource.
  ///
  /// In en, this message translates to:
  /// **'Rate {source} of {date} (the same as the budget)'**
  String convertRateSource(String source, String date);

  /// No description provided for @convertRateEcb.
  ///
  /// In en, this message translates to:
  /// **'European Central Bank rate of {date} (the same as the budget)'**
  String convertRateEcb(Object date);

  /// No description provided for @convertUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get convertUnits;

  /// No description provided for @convertValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get convertValue;

  /// No description provided for @convertShoeSizes.
  ///
  /// In en, this message translates to:
  /// **'Shoe sizes'**
  String get convertShoeSizes;

  /// No description provided for @convertUsMen.
  ///
  /// In en, this message translates to:
  /// **'US men'**
  String get convertUsMen;

  /// No description provided for @convertUsWomen.
  ///
  /// In en, this message translates to:
  /// **'US women'**
  String get convertUsWomen;

  /// No description provided for @convertSizesNote.
  ///
  /// In en, this message translates to:
  /// **'Indicative table: sizes change between brands, always try them on.'**
  String get convertSizesNote;

  /// No description provided for @convertTip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get convertTip;

  /// No description provided for @convertTipBill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get convertTipBill;

  /// No description provided for @convertTipPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get convertTipPeople;

  /// No description provided for @convertTipResult.
  ///
  /// In en, this message translates to:
  /// **'Tip {tip} · total {total} · {each} each'**
  String convertTipResult(String tip, String total, String each);

  /// No description provided for @convertSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Currencies of the trip'**
  String get convertSubtitle;

  /// No description provided for @convertQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get convertQuick;

  /// No description provided for @zoneSource.
  ///
  /// In en, this message translates to:
  /// **'City data: Open-Meteo.com (CC BY 4.0)'**
  String get zoneSource;

  /// No description provided for @weatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weatherTitle;

  /// No description provided for @weatherForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get weatherForecast;

  /// No description provided for @weatherForecastNote.
  ///
  /// In en, this message translates to:
  /// **'16-day forecast for {place}. Trip days are marked «Trip».'**
  String weatherForecastNote(String place);

  /// No description provided for @weatherTripFar.
  ///
  /// In en, this message translates to:
  /// **'The trip is beyond the 16 days of forecast: meanwhile see the weather of these days at the destination and the typical climate of the period.'**
  String get weatherTripFar;

  /// No description provided for @weatherTripDay.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get weatherTripDay;

  /// No description provided for @weatherHours.
  ///
  /// In en, this message translates to:
  /// **'Hour by hour · {day}'**
  String weatherHours(String day);

  /// No description provided for @weatherRainChance.
  ///
  /// In en, this message translates to:
  /// **'{value}% rain'**
  String weatherRainChance(String value);

  /// No description provided for @weatherSun.
  ///
  /// In en, this message translates to:
  /// **'Sunrise {sunrise} · sunset {sunset}'**
  String weatherSun(String sunrise, String sunset);

  /// No description provided for @weatherWindUv.
  ///
  /// In en, this message translates to:
  /// **'Wind up to {wind} km/h · UV {uv}'**
  String weatherWindUv(String wind, String uv);

  /// No description provided for @weatherClimate.
  ///
  /// In en, this message translates to:
  /// **'Typical climate of the period'**
  String get weatherClimate;

  /// No description provided for @weatherClimateBody.
  ///
  /// In en, this message translates to:
  /// **'Average of the same days in {years}: highs {max}°, lows {min}°, {precip} mm of rain a day, rainy days {rainy}%.'**
  String weatherClimateBody(String years, String max, String min, String precip, String rainy);

  /// No description provided for @weatherClimateNone.
  ///
  /// In en, this message translates to:
  /// **'Typical climate not available now.'**
  String get weatherClimateNone;

  /// No description provided for @weatherAir.
  ///
  /// In en, this message translates to:
  /// **'Air and pollen'**
  String get weatherAir;

  /// No description provided for @weatherAirIndex.
  ///
  /// In en, this message translates to:
  /// **'Air quality: {level} (European index {value})'**
  String weatherAirIndex(String level, String value);

  /// No description provided for @weatherAirNone.
  ///
  /// In en, this message translates to:
  /// **'Air quality not available for this day.'**
  String get weatherAirNone;

  /// No description provided for @weatherPollenNone.
  ///
  /// In en, this message translates to:
  /// **'Pollen: no data (only in Europe and in the pollen season).'**
  String get weatherPollenNone;

  /// No description provided for @weatherPollenLine.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {level}'**
  String weatherPollenLine(String kind, String level);

  /// No description provided for @weatherWear.
  ///
  /// In en, this message translates to:
  /// **'What to wear'**
  String get weatherWear;

  /// No description provided for @weatherWearNote.
  ///
  /// In en, this message translates to:
  /// **'Advice from fixed rules on temperature, rain, snow, wind and UV.'**
  String get weatherWearNote;

  /// No description provided for @weatherUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Weather not available now. Try again later.'**
  String get weatherUnavailable;

  /// No description provided for @weatherNoDestination.
  ///
  /// In en, this message translates to:
  /// **'The trip has no destination on the map: add it in the trip settings.'**
  String get weatherNoDestination;

  /// No description provided for @weatherForCity.
  ///
  /// In en, this message translates to:
  /// **'Forecast for {city}'**
  String weatherForCity(String city);

  /// No description provided for @weatherRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get weatherRetry;

  /// No description provided for @weatherStale.
  ///
  /// In en, this message translates to:
  /// **'The weather service does not answer: you see the data of the last update.'**
  String get weatherStale;

  /// No description provided for @weatherUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated on {date} at {time}'**
  String weatherUpdated(String date, String time);

  /// No description provided for @weatherOpen3b.
  ///
  /// In en, this message translates to:
  /// **'Open on 3B Meteo'**
  String get weatherOpen3b;

  /// No description provided for @weatherSource.
  ///
  /// In en, this message translates to:
  /// **'Weather data: Open-Meteo.com (CC BY 4.0), summarised by day.'**
  String get weatherSource;

  /// No description provided for @weatherSkyClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get weatherSkyClear;

  /// No description provided for @weatherSkyPartly.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get weatherSkyPartly;

  /// No description provided for @weatherSkyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherSkyCloudy;

  /// No description provided for @weatherSkyFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get weatherSkyFog;

  /// No description provided for @weatherSkyDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Drizzle'**
  String get weatherSkyDrizzle;

  /// No description provided for @weatherSkyRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherSkyRain;

  /// No description provided for @weatherSkySnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherSkySnow;

  /// No description provided for @weatherSkyStorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get weatherSkyStorm;

  /// No description provided for @weatherWearLight.
  ///
  /// In en, this message translates to:
  /// **'Light, breathable clothes'**
  String get weatherWearLight;

  /// No description provided for @weatherWearSunHat.
  ///
  /// In en, this message translates to:
  /// **'Hat and sunscreen'**
  String get weatherWearSunHat;

  /// No description provided for @weatherWearTshirt.
  ///
  /// In en, this message translates to:
  /// **'T-shirt'**
  String get weatherWearTshirt;

  /// No description provided for @weatherWearLightLayer.
  ///
  /// In en, this message translates to:
  /// **'A light layer for the evening'**
  String get weatherWearLightLayer;

  /// No description provided for @weatherWearSweater.
  ///
  /// In en, this message translates to:
  /// **'Sweatshirt or light jacket'**
  String get weatherWearSweater;

  /// No description provided for @weatherWearWarmCoat.
  ///
  /// In en, this message translates to:
  /// **'Warm jacket'**
  String get weatherWearWarmCoat;

  /// No description provided for @weatherWearHeavyCoat.
  ///
  /// In en, this message translates to:
  /// **'Winter coat'**
  String get weatherWearHeavyCoat;

  /// No description provided for @weatherWearHatGloves.
  ///
  /// In en, this message translates to:
  /// **'Beanie, scarf and gloves'**
  String get weatherWearHatGloves;

  /// No description provided for @weatherWearUmbrella.
  ///
  /// In en, this message translates to:
  /// **'Umbrella or raincoat'**
  String get weatherWearUmbrella;

  /// No description provided for @weatherWearBoots.
  ///
  /// In en, this message translates to:
  /// **'Waterproof shoes'**
  String get weatherWearBoots;

  /// No description provided for @weatherWearWindproof.
  ///
  /// In en, this message translates to:
  /// **'Windproof jacket'**
  String get weatherWearWindproof;

  /// No description provided for @weatherWearSunscreen.
  ///
  /// In en, this message translates to:
  /// **'Sunscreen'**
  String get weatherWearSunscreen;

  /// No description provided for @weatherAirGood.
  ///
  /// In en, this message translates to:
  /// **'good'**
  String get weatherAirGood;

  /// No description provided for @weatherAirFair.
  ///
  /// In en, this message translates to:
  /// **'fair'**
  String get weatherAirFair;

  /// No description provided for @weatherAirModerate.
  ///
  /// In en, this message translates to:
  /// **'moderate'**
  String get weatherAirModerate;

  /// No description provided for @weatherAirPoor.
  ///
  /// In en, this message translates to:
  /// **'poor'**
  String get weatherAirPoor;

  /// No description provided for @weatherAirVeryPoor.
  ///
  /// In en, this message translates to:
  /// **'very poor'**
  String get weatherAirVeryPoor;

  /// No description provided for @weatherPollenLow.
  ///
  /// In en, this message translates to:
  /// **'low'**
  String get weatherPollenLow;

  /// No description provided for @weatherPollenMedium.
  ///
  /// In en, this message translates to:
  /// **'medium'**
  String get weatherPollenMedium;

  /// No description provided for @weatherPollenHigh.
  ///
  /// In en, this message translates to:
  /// **'high'**
  String get weatherPollenHigh;

  /// No description provided for @weatherPollenAlder.
  ///
  /// In en, this message translates to:
  /// **'Alder'**
  String get weatherPollenAlder;

  /// No description provided for @weatherPollenBirch.
  ///
  /// In en, this message translates to:
  /// **'Birch'**
  String get weatherPollenBirch;

  /// No description provided for @weatherPollenGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass'**
  String get weatherPollenGrass;

  /// No description provided for @weatherPollenMugwort.
  ///
  /// In en, this message translates to:
  /// **'Mugwort'**
  String get weatherPollenMugwort;

  /// No description provided for @weatherPollenOlive.
  ///
  /// In en, this message translates to:
  /// **'Olive'**
  String get weatherPollenOlive;

  /// No description provided for @weatherPollenRagweed.
  ///
  /// In en, this message translates to:
  /// **'Ragweed'**
  String get weatherPollenRagweed;

  /// No description provided for @countryInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Country info'**
  String get countryInfoTitle;

  /// No description provided for @countryInfoVerify.
  ///
  /// In en, this message translates to:
  /// **'Always check official sources before leaving: this data comes from open sources and may be incomplete or out of date.'**
  String get countryInfoVerify;

  /// No description provided for @countryInfoCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryInfoCountry;

  /// No description provided for @countryInfoPick.
  ///
  /// In en, this message translates to:
  /// **'Choose a country to see its information.'**
  String get countryInfoPick;

  /// No description provided for @countryInfoPractical.
  ///
  /// In en, this message translates to:
  /// **'Practical information'**
  String get countryInfoPractical;

  /// No description provided for @countryInfoCallingCode.
  ///
  /// In en, this message translates to:
  /// **'Calling code'**
  String get countryInfoCallingCode;

  /// No description provided for @countryInfoEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get countryInfoEmergency;

  /// No description provided for @countryInfoUsePolice.
  ///
  /// In en, this message translates to:
  /// **'police'**
  String get countryInfoUsePolice;

  /// No description provided for @countryInfoUseFire.
  ///
  /// In en, this message translates to:
  /// **'fire brigade'**
  String get countryInfoUseFire;

  /// No description provided for @countryInfoUseAmbulance.
  ///
  /// In en, this message translates to:
  /// **'ambulance'**
  String get countryInfoUseAmbulance;

  /// No description provided for @countryInfoUseGeneral.
  ///
  /// In en, this message translates to:
  /// **'general emergency number'**
  String get countryInfoUseGeneral;

  /// No description provided for @countryInfoUseCoastGuard.
  ///
  /// In en, this message translates to:
  /// **'coast guard'**
  String get countryInfoUseCoastGuard;

  /// No description provided for @countryInfoUseDeaf.
  ///
  /// In en, this message translates to:
  /// **'for deaf people'**
  String get countryInfoUseDeaf;

  /// No description provided for @countryInfoPlugs.
  ///
  /// In en, this message translates to:
  /// **'Power plugs'**
  String get countryInfoPlugs;

  /// No description provided for @countryInfoPlugType.
  ///
  /// In en, this message translates to:
  /// **'Type {letters}'**
  String countryInfoPlugType(String letters);

  /// No description provided for @countryInfoVoltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get countryInfoVoltage;

  /// No description provided for @countryInfoDriving.
  ///
  /// In en, this message translates to:
  /// **'Driving side'**
  String get countryInfoDriving;

  /// No description provided for @countryInfoDrivingLeft.
  ///
  /// In en, this message translates to:
  /// **'Drive on the left'**
  String get countryInfoDrivingLeft;

  /// No description provided for @countryInfoDrivingRight.
  ///
  /// In en, this message translates to:
  /// **'Drive on the right'**
  String get countryInfoDrivingRight;

  /// No description provided for @countryInfoTimeZones.
  ///
  /// In en, this message translates to:
  /// **'Time zones'**
  String get countryInfoTimeZones;

  /// No description provided for @countryInfoSource.
  ///
  /// In en, this message translates to:
  /// **'Source: {source} ({licence}) · data of {date}'**
  String countryInfoSource(String source, String licence, String date);

  /// No description provided for @countryInfoOfficial.
  ///
  /// In en, this message translates to:
  /// **'Official pages'**
  String get countryInfoOfficial;

  /// No description provided for @countryInfoOfficialBody.
  ///
  /// In en, this message translates to:
  /// **'Drinking water, health, documents, visas and entry requirements: we have no reliable open source, so we do not show them. Read them on the official page.'**
  String get countryInfoOfficialBody;

  /// No description provided for @countryInfoViaggiareSicuri.
  ///
  /// In en, this message translates to:
  /// **'Viaggiare Sicuri (Italian Foreign Ministry)'**
  String get countryInfoViaggiareSicuri;

  /// No description provided for @countryInfoConsulate.
  ///
  /// In en, this message translates to:
  /// **'Find the consulate (Italian Foreign Ministry)'**
  String get countryInfoConsulate;

  /// No description provided for @countryInfoWikidata.
  ///
  /// In en, this message translates to:
  /// **'Page on Wikidata'**
  String get countryInfoWikidata;

  /// No description provided for @countryInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{name} · useful things to know'**
  String countryInfoSubtitle(String name);

  /// No description provided for @countryInfoBefore.
  ///
  /// In en, this message translates to:
  /// **'Before leaving'**
  String get countryInfoBefore;

  /// No description provided for @countryInfoOnSite.
  ///
  /// In en, this message translates to:
  /// **'On site'**
  String get countryInfoOnSite;

  /// No description provided for @countryInfoHelp.
  ///
  /// In en, this message translates to:
  /// **'If you need help'**
  String get countryInfoHelp;

  /// No description provided for @tripMoreCountryInfo.
  ///
  /// In en, this message translates to:
  /// **'Country info'**
  String get tripMoreCountryInfo;

  /// No description provided for @tripMoreCountryInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Emergencies, plugs, driving, time zones and official pages'**
  String get tripMoreCountryInfoSubtitle;

  /// No description provided for @tripMoreSearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find an item in all the sections of the trip'**
  String get tripMoreSearchSubtitle;

  /// No description provided for @tripSideBarSearch.
  ///
  /// In en, this message translates to:
  /// **'Search the trip'**
  String get tripSideBarSearch;

  /// No description provided for @tripSideBarSearchKey.
  ///
  /// In en, this message translates to:
  /// **'Ctrl K'**
  String get tripSideBarSearchKey;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @searchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'In the whole trip'**
  String get searchSubtitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search stays, transport, notes…'**
  String get searchHint;

  /// No description provided for @searchStart.
  ///
  /// In en, this message translates to:
  /// **'Write one or more words: I search names, texts, notes, addresses and booking codes in the trip sections. Other people\'s private notes and checklists never appear.'**
  String get searchStart;

  /// No description provided for @searchRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecent;

  /// No description provided for @searchClearRecent.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchClearRecent;

  /// No description provided for @searchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No results for «{query}».'**
  String searchEmpty(String query);

  /// No description provided for @searchCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String searchCount(int count);

  /// No description provided for @searchMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get searchMore;

  /// No description provided for @searchRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get searchRefresh;

  /// No description provided for @searchError.
  ///
  /// In en, this message translates to:
  /// **'Search not available now.'**
  String get searchError;

  /// No description provided for @searchRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get searchRetry;

  /// No description provided for @searchSectionCount.
  ///
  /// In en, this message translates to:
  /// **'{section} ({count})'**
  String searchSectionCount(String section, int count);

  /// No description provided for @tripSectionFocusHidden.
  ///
  /// In en, this message translates to:
  /// **'The item you searched for is hidden by the active filters: change the filters to see it.'**
  String get tripSectionFocusHidden;

  /// No description provided for @tripMoreExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get tripMoreExport;

  /// No description provided for @tripMoreExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trip calendar (.ics) and PDF'**
  String get tripMoreExportSubtitle;

  /// No description provided for @tripMoreCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add to calendar'**
  String get tripMoreCalendar;

  /// No description provided for @tripMoreCalendarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stays, transport and bookings in your calendar'**
  String get tripMoreCalendarSubtitle;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportTitle;

  /// No description provided for @exportIcs.
  ///
  /// In en, this message translates to:
  /// **'Calendar (.ics)'**
  String get exportIcs;

  /// No description provided for @exportIcsBody.
  ///
  /// In en, this message translates to:
  /// **'Download a file to open with Google Calendar, Apple Calendar or Outlook. Times use the city time zone when you chose one, otherwise local time; stays fill the days from check-in to check-out; cancelled items are left out.'**
  String get exportIcsBody;

  /// No description provided for @exportIcsPick.
  ///
  /// In en, this message translates to:
  /// **'What to put in the calendar'**
  String get exportIcsPick;

  /// No description provided for @exportIcsDownload.
  ///
  /// In en, this message translates to:
  /// **'Download calendar'**
  String get exportIcsDownload;

  /// No description provided for @exportIcsDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 event in the calendar} other{{count} events in the calendar}}'**
  String exportIcsDone(int count);

  /// No description provided for @exportIcsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No item with a date in the chosen categories.'**
  String get exportIcsEmpty;

  /// No description provided for @exportIcsFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed: try again from the browser.'**
  String get exportIcsFailed;

  /// No description provided for @calendarIntro.
  ///
  /// In en, this message translates to:
  /// **'Download the calendar file and open it with Google Calendar, Apple, Outlook or another calendar. The file does not update by itself: if the trip changes, download it again.'**
  String get calendarIntro;

  /// No description provided for @calendarCheckInOut.
  ///
  /// In en, this message translates to:
  /// **'Check-in and check-out'**
  String get calendarCheckInOut;

  /// No description provided for @calendarEvents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no events} =1{1 event} other{{count} events}}'**
  String calendarEvents(int count);

  /// No description provided for @calendarDownload.
  ///
  /// In en, this message translates to:
  /// **'Download the calendar (.ics)'**
  String get calendarDownload;

  /// No description provided for @calendarOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you download the file: no shared link is created.'**
  String get calendarOnlyYou;

  /// No description provided for @exportIcsCode.
  ///
  /// In en, this message translates to:
  /// **'Booking code: {code}'**
  String exportIcsCode(String code);

  /// No description provided for @exportIcsCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in {time}'**
  String exportIcsCheckIn(String time);

  /// No description provided for @exportIcsCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Check-out {time}'**
  String exportIcsCheckOut(String time);

  /// No description provided for @tripMoreStats.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get tripMoreStats;

  /// No description provided for @tripMoreStatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Nights, places, expenses, transport and restaurants'**
  String get tripMoreStatsSubtitle;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsNights.
  ///
  /// In en, this message translates to:
  /// **'Nights'**
  String get statsNights;

  /// No description provided for @statsCities.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get statsCities;

  /// No description provided for @statsSpent.
  ///
  /// In en, this message translates to:
  /// **'Shared expenses'**
  String get statsSpent;

  /// No description provided for @statsPlannedTitle.
  ///
  /// In en, this message translates to:
  /// **'Planned and spent'**
  String get statsPlannedTitle;

  /// No description provided for @statsPlannedStays.
  ///
  /// In en, this message translates to:
  /// **'Stays'**
  String get statsPlannedStays;

  /// No description provided for @statsPlannedTransports.
  ///
  /// In en, this message translates to:
  /// **'Transports'**
  String get statsPlannedTransports;

  /// No description provided for @statsPlannedBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get statsPlannedBookings;

  /// No description provided for @statsPlannedRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Restaurants'**
  String get statsPlannedRestaurants;

  /// No description provided for @statsPlannedLine.
  ///
  /// In en, this message translates to:
  /// **'Planned {planned} · Spent {spent} · Difference {diff}'**
  String statsPlannedLine(String planned, String spent, String diff);

  /// No description provided for @statsPlannedPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial: some amounts have no exchange rate.'**
  String get statsPlannedPartial;

  /// No description provided for @statsPlannedNote.
  ///
  /// In en, this message translates to:
  /// **'Planned: expected cost of the items. Spent: total of the linked expenses. Cancelled items excluded.'**
  String get statsPlannedNote;

  /// No description provided for @budgetTrendByDay.
  ///
  /// In en, this message translates to:
  /// **'By day'**
  String get budgetTrendByDay;

  /// No description provided for @budgetTrendPeak.
  ///
  /// In en, this message translates to:
  /// **'Highest: {amount} ({period})'**
  String budgetTrendPeak(String amount, String period);

  /// No description provided for @budgetTrendByMonth.
  ///
  /// In en, this message translates to:
  /// **'By month'**
  String get budgetTrendByMonth;

  /// No description provided for @statsByCategory.
  ///
  /// In en, this message translates to:
  /// **'Expenses by category'**
  String get statsByCategory;

  /// No description provided for @statsByPerson.
  ///
  /// In en, this message translates to:
  /// **'Expenses by person'**
  String get statsByPerson;

  /// No description provided for @statsExpensesNote.
  ///
  /// In en, this message translates to:
  /// **'Shared expenses you take part in, in the trip currency, with the same rates and totals as the expenses dashboard; cancelled expenses do not count.'**
  String get statsExpensesNote;

  /// No description provided for @statsPartial.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 expense without a rate is not in the totals.} other{{count} expenses without a rate are not in the totals.}}'**
  String statsPartial(int count);

  /// No description provided for @statsNoExpenses.
  ///
  /// In en, this message translates to:
  /// **'No shared expenses.'**
  String get statsNoExpenses;

  /// No description provided for @statsExpensesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Expenses not available now: open the page again later.'**
  String get statsExpensesUnavailable;

  /// No description provided for @statsPlaces.
  ///
  /// In en, this message translates to:
  /// **'Countries and cities'**
  String get statsPlaces;

  /// No description provided for @statsPlacesNote.
  ///
  /// In en, this message translates to:
  /// **'From the trip stays.'**
  String get statsPlacesNote;

  /// No description provided for @statsNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get statsNone;

  /// No description provided for @statsTransports.
  ///
  /// In en, this message translates to:
  /// **'Transport by type'**
  String get statsTransports;

  /// No description provided for @statsFoodAndPlaces.
  ///
  /// In en, this message translates to:
  /// **'Restaurants and places'**
  String get statsFoodAndPlaces;

  /// No description provided for @statsTried.
  ///
  /// In en, this message translates to:
  /// **'Restaurants tried: {tried} of {total}'**
  String statsTried(int tried, int total);

  /// No description provided for @statsRating.
  ///
  /// In en, this message translates to:
  /// **'Average rating: {value} stars'**
  String statsRating(String value);

  /// No description provided for @statsVisited.
  ///
  /// In en, this message translates to:
  /// **'Places visited: {visited} of {total}'**
  String statsVisited(int visited, int total);

  /// No description provided for @statsError.
  ///
  /// In en, this message translates to:
  /// **'Statistics not available now.'**
  String get statsError;

  /// No description provided for @statsRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get statsRetry;

  /// No description provided for @statsDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get statsDays;

  /// No description provided for @statsVisitedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places visited'**
  String get statsVisitedPlaces;

  /// No description provided for @statsKm.
  ///
  /// In en, this message translates to:
  /// **'between stops'**
  String get statsKm;

  /// No description provided for @statsKmPerDay.
  ///
  /// In en, this message translates to:
  /// **'Distance between stops per day'**
  String get statsKmPerDay;

  /// No description provided for @statsKmNote.
  ///
  /// In en, this message translates to:
  /// **'As the crow flies between the Itinerary stops: an estimate.'**
  String get statsKmNote;

  /// No description provided for @statsInShort.
  ///
  /// In en, this message translates to:
  /// **'In short'**
  String get statsInShort;

  /// No description provided for @statsSeeExpenses.
  ///
  /// In en, this message translates to:
  /// **'See Expenses'**
  String get statsSeeExpenses;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Trip PDF'**
  String get exportPdf;

  /// No description provided for @exportPdfBody.
  ///
  /// In en, this message translates to:
  /// **'A summary to print or save as PDF: stays, transport, bookings and booked restaurants by date, with the links of the trip folder and of the memory albums. It opens in a new tab: choose «Save as PDF» when printing.'**
  String get exportPdfBody;

  /// No description provided for @exportPdfButton.
  ///
  /// In en, this message translates to:
  /// **'Open the PDF'**
  String get exportPdfButton;

  /// No description provided for @exportPdfBlocked.
  ///
  /// In en, this message translates to:
  /// **'The browser blocked the new tab: allow pop-ups for this site and try again.'**
  String get exportPdfBlocked;

  /// No description provided for @exportPdfName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get exportPdfName;

  /// No description provided for @exportPdfWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get exportPdfWhen;

  /// No description provided for @exportPdfPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get exportPdfPlace;

  /// No description provided for @exportPdfCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get exportPdfCode;

  /// No description provided for @exportPdfCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get exportPdfCost;

  /// No description provided for @exportPdfPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned {amount}'**
  String exportPdfPlanned(String amount);

  /// No description provided for @exportPdfSpent.
  ///
  /// In en, this message translates to:
  /// **'Expense {amount}'**
  String exportPdfSpent(String amount);

  /// No description provided for @exportPdfTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get exportPdfTotal;

  /// No description provided for @exportPdfRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get exportPdfRoute;

  /// No description provided for @exportPdfDeparture.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get exportPdfDeparture;

  /// No description provided for @exportPdfArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival'**
  String get exportPdfArrival;

  /// No description provided for @exportPdfFolder.
  ///
  /// In en, this message translates to:
  /// **'Trip folder'**
  String get exportPdfFolder;

  /// No description provided for @exportPdfGenerated.
  ///
  /// In en, this message translates to:
  /// **'Created on {date} with Amaterasu Trip'**
  String exportPdfGenerated(String date);

  /// No description provided for @exportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what goes in the report'**
  String get exportSubtitle;

  /// No description provided for @exportPackAll.
  ///
  /// In en, this message translates to:
  /// **'Whole trip'**
  String get exportPackAll;

  /// No description provided for @exportPackExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses only'**
  String get exportPackExpenses;

  /// No description provided for @exportPackDeparture.
  ///
  /// In en, this message translates to:
  /// **'For the departure'**
  String get exportPackDeparture;

  /// No description provided for @exportPartStays.
  ///
  /// In en, this message translates to:
  /// **'Addresses, dates, check-in'**
  String get exportPartStays;

  /// No description provided for @exportPartTransports.
  ///
  /// In en, this message translates to:
  /// **'Routes and times'**
  String get exportPartTransports;

  /// No description provided for @exportPartReservations.
  ///
  /// In en, this message translates to:
  /// **'Activities and tickets'**
  String get exportPartReservations;

  /// No description provided for @exportPartRestaurants.
  ///
  /// In en, this message translates to:
  /// **'Booked, by date'**
  String get exportPartRestaurants;

  /// No description provided for @exportPartMemories.
  ///
  /// In en, this message translates to:
  /// **'Trip folder and albums'**
  String get exportPartMemories;

  /// No description provided for @exportPartExpenses.
  ///
  /// In en, this message translates to:
  /// **'Totals, categories, who owes whom'**
  String get exportPartExpenses;

  /// No description provided for @exportCodes.
  ///
  /// In en, this message translates to:
  /// **'Booking codes'**
  String get exportCodes;

  /// No description provided for @exportCodesNote.
  ///
  /// In en, this message translates to:
  /// **'Off by default: the PDF can be forwarded.'**
  String get exportCodesNote;

  /// No description provided for @exportPdfContains.
  ///
  /// In en, this message translates to:
  /// **'Contains: {list}'**
  String exportPdfContains(String list);

  /// No description provided for @exportPdfDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String exportPdfDays(int count);

  /// No description provided for @tripMoreAudit.
  ///
  /// In en, this message translates to:
  /// **'Audit Trail'**
  String get tripMoreAudit;

  /// No description provided for @tripMoreAuditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who changed what and when'**
  String get tripMoreAuditSubtitle;

  /// No description provided for @auditTitle.
  ///
  /// In en, this message translates to:
  /// **'Audit Trail'**
  String get auditTitle;

  /// No description provided for @auditIntro.
  ///
  /// In en, this message translates to:
  /// **'Register of the changes to the trip sections: who, what and when, with the value before and after. Only the server writes it and nobody can change or delete it. Private notes and checklists are never in it.'**
  String get auditIntro;

  /// No description provided for @auditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No change recorded with these filters.'**
  String get auditEmpty;

  /// No description provided for @auditExpensesFiltersNote.
  ///
  /// In en, this message translates to:
  /// **'Person, action and period do not apply to expenses: here is all the budget history you can see.'**
  String get auditExpensesFiltersNote;

  /// No description provided for @auditMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get auditMore;

  /// No description provided for @auditError.
  ///
  /// In en, this message translates to:
  /// **'Register not available now.'**
  String get auditError;

  /// No description provided for @auditRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get auditRetry;

  /// No description provided for @auditCreate.
  ///
  /// In en, this message translates to:
  /// **'{name} created'**
  String auditCreate(String name);

  /// No description provided for @auditUpdate.
  ///
  /// In en, this message translates to:
  /// **'{name} changed'**
  String auditUpdate(String name);

  /// No description provided for @auditDelete.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String auditDelete(String name);

  /// No description provided for @auditFilterSection.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get auditFilterSection;

  /// No description provided for @auditFilterPerson.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get auditFilterPerson;

  /// No description provided for @auditFilterAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get auditFilterAction;

  /// No description provided for @auditFilterPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get auditFilterPeriod;

  /// No description provided for @auditAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get auditAll;

  /// No description provided for @auditActionCreate.
  ///
  /// In en, this message translates to:
  /// **'Creation'**
  String get auditActionCreate;

  /// No description provided for @auditActionUpdate.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get auditActionUpdate;

  /// No description provided for @auditActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Deletion'**
  String get auditActionDelete;

  /// No description provided for @auditLast7.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get auditLast7;

  /// No description provided for @auditLast30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get auditLast30;

  /// No description provided for @auditDeletedUser.
  ///
  /// In en, this message translates to:
  /// **'Deleted user'**
  String get auditDeletedUser;

  /// No description provided for @auditFormerTraveler.
  ///
  /// In en, this message translates to:
  /// **'Former traveler'**
  String get auditFormerTraveler;

  /// No description provided for @auditUnknownPerson.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get auditUnknownPerson;

  /// No description provided for @auditEmptyValue.
  ///
  /// In en, this message translates to:
  /// **'(empty)'**
  String get auditEmptyValue;

  /// No description provided for @auditUntitled.
  ///
  /// In en, this message translates to:
  /// **'(untitled)'**
  String get auditUntitled;

  /// No description provided for @auditFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get auditFieldName;

  /// No description provided for @auditFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get auditFieldTitle;

  /// No description provided for @auditFieldText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get auditFieldText;

  /// No description provided for @auditFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get auditFieldStatus;

  /// No description provided for @auditFieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get auditFieldDate;

  /// No description provided for @auditFieldTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get auditFieldTime;

  /// No description provided for @auditFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get auditFieldNotes;

  /// No description provided for @auditFieldExpense.
  ///
  /// In en, this message translates to:
  /// **'Linked expense'**
  String get auditFieldExpense;

  /// No description provided for @auditFieldItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get auditFieldItems;

  /// No description provided for @auditFieldVotes.
  ///
  /// In en, this message translates to:
  /// **'Votes'**
  String get auditFieldVotes;

  /// No description provided for @auditFieldBookingCode.
  ///
  /// In en, this message translates to:
  /// **'Booking code'**
  String get auditFieldBookingCode;

  /// No description provided for @auditFieldDeparture.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get auditFieldDeparture;

  /// No description provided for @auditFieldArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival'**
  String get auditFieldArrival;

  /// No description provided for @auditFieldCost.
  ///
  /// In en, this message translates to:
  /// **'Expected cost'**
  String get auditFieldCost;

  /// No description provided for @auditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who did what in the trip'**
  String get auditSubtitle;

  /// No description provided for @auditViewAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get auditViewAll;

  /// No description provided for @auditViewExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get auditViewExpenses;

  /// No description provided for @auditToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get auditToday;

  /// No description provided for @auditYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get auditYesterday;

  /// No description provided for @authGoogleErrorCode.
  ///
  /// In en, this message translates to:
  /// **'Google error: {code}'**
  String authGoogleErrorCode(String code);

  /// No description provided for @authGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to sign in with Google.'**
  String get authGoogleFailed;

  /// No description provided for @accountLogoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Logout failed. Try again.'**
  String get accountLogoutFailed;

  /// No description provided for @driveBrowserLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the Google Drive folders.'**
  String get driveBrowserLoadError;

  /// No description provided for @driveBrowserNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get driveBrowserNewFolder;

  /// No description provided for @driveBrowserFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get driveBrowserFolderName;

  /// No description provided for @driveBrowserCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get driveBrowserCancel;

  /// No description provided for @driveBrowserCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get driveBrowserCreate;

  /// No description provided for @driveBrowserCreateError.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the folder.'**
  String get driveBrowserCreateError;

  /// No description provided for @driveBrowserTripFolderError.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the trip folder.'**
  String get driveBrowserTripFolderError;

  /// No description provided for @driveBrowserTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose where to save'**
  String get driveBrowserTitle;

  /// No description provided for @driveBrowserEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get driveBrowserEmpty;

  /// No description provided for @driveBrowserEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'You can create the trip folder here or add a new folder.'**
  String get driveBrowserEmptyHint;

  /// No description provided for @driveBrowserTripFolder.
  ///
  /// In en, this message translates to:
  /// **'Trip folder'**
  String get driveBrowserTripFolder;

  /// No description provided for @driveBrowserCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating...'**
  String get driveBrowserCreating;

  /// No description provided for @driveBrowserCreateHere.
  ///
  /// In en, this message translates to:
  /// **'Create the folder here'**
  String get driveBrowserCreateHere;

  /// No description provided for @itineraryViewTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get itineraryViewTimeline;

  /// No description provided for @itineraryViewDay.
  ///
  /// In en, this message translates to:
  /// **'Day by day'**
  String get itineraryViewDay;

  /// No description provided for @itineraryViewMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get itineraryViewMap;

  /// No description provided for @itineraryDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {number} · {date}'**
  String itineraryDayTitle(int number, String date);

  /// No description provided for @itineraryNoZone.
  ///
  /// In en, this message translates to:
  /// **'No zone'**
  String get itineraryNoZone;

  /// No description provided for @itineraryFreeDay.
  ///
  /// In en, this message translates to:
  /// **'Free day'**
  String get itineraryFreeDay;

  /// No description provided for @itineraryFreeItem.
  ///
  /// In en, this message translates to:
  /// **'Free item'**
  String get itineraryFreeItem;

  /// No description provided for @itineraryActual.
  ///
  /// In en, this message translates to:
  /// **'Done instead: {text}'**
  String itineraryActual(String text);

  /// No description provided for @itineraryOverlap.
  ///
  /// In en, this message translates to:
  /// **'«{first}» and «{second}» overlap.'**
  String itineraryOverlap(String first, String second);

  /// No description provided for @itineraryEmptyDays.
  ///
  /// In en, this message translates to:
  /// **'Days without items: {days}.'**
  String itineraryEmptyDays(String days);

  /// No description provided for @itineraryEmptyDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day without items} other{{count} days without items}}'**
  String itineraryEmptyDaysShort(int count);

  /// No description provided for @itineraryLeg.
  ///
  /// In en, this message translates to:
  /// **'{distance} as the crow flies to «{name}»'**
  String itineraryLeg(String distance, String name);

  /// No description provided for @itineraryWalk.
  ///
  /// In en, this message translates to:
  /// **'Open walking route on Google Maps'**
  String get itineraryWalk;

  /// No description provided for @itineraryWalkMinutes.
  ///
  /// In en, this message translates to:
  /// **'~{minutes} min on foot · {distance}'**
  String itineraryWalkMinutes(int minutes, String distance);

  /// No description provided for @itineraryTight.
  ///
  /// In en, this message translates to:
  /// **'Tight time: {gap} min between the stops, on foot it takes {walk} ({distance})'**
  String itineraryTight(int gap, int walk, String distance);

  /// No description provided for @itinerarySleepAt.
  ///
  /// In en, this message translates to:
  /// **'Sleep at: {name}'**
  String itinerarySleepAt(String name);

  /// No description provided for @itineraryTabDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get itineraryTabDays;

  /// No description provided for @itineraryTabLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get itineraryTabLine;

  /// No description provided for @itineraryTabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get itineraryTabMap;

  /// No description provided for @itinerarySubDays.
  ///
  /// In en, this message translates to:
  /// **'{name} · {count, plural, =1{1 day} other{{count} days}}'**
  String itinerarySubDays(String name, int count);

  /// No description provided for @itinerarySubLine.
  ///
  /// In en, this message translates to:
  /// **'The whole trip at a glance'**
  String get itinerarySubLine;

  /// No description provided for @itinerarySubMap.
  ///
  /// In en, this message translates to:
  /// **'Map · by day and by area'**
  String get itinerarySubMap;

  /// No description provided for @itineraryLineNights.
  ///
  /// In en, this message translates to:
  /// **'{name} · {count, plural, =1{1 night} other{{count} nights}}'**
  String itineraryLineNights(String name, int count);

  /// No description provided for @itineraryLineHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a day to open it.'**
  String get itineraryLineHint;

  /// No description provided for @itineraryBackToMap.
  ///
  /// In en, this message translates to:
  /// **'Back to the map'**
  String get itineraryBackToMap;

  /// No description provided for @itineraryLineNoStay.
  ///
  /// In en, this message translates to:
  /// **'No place to stay'**
  String get itineraryLineNoStay;

  /// No description provided for @itineraryLineInTransit.
  ///
  /// In en, this message translates to:
  /// **'Travelling · {name}'**
  String itineraryLineInTransit(String name);

  /// No description provided for @itineraryMapAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get itineraryMapAll;

  /// No description provided for @itineraryMapDaySummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stop} other{{count} stops}} · {distance}'**
  String itineraryMapDaySummary(int count, String distance);

  /// No description provided for @itineraryMapsFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open Google Maps.'**
  String get itineraryMapsFailed;

  /// No description provided for @itineraryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get itineraryAdd;

  /// No description provided for @itineraryAddFree.
  ///
  /// In en, this message translates to:
  /// **'Free item'**
  String get itineraryAddFree;

  /// No description provided for @itineraryAddFreeDay.
  ///
  /// In en, this message translates to:
  /// **'Free day'**
  String get itineraryAddFreeDay;

  /// No description provided for @itineraryAddExisting.
  ///
  /// In en, this message translates to:
  /// **'From a section'**
  String get itineraryAddExisting;

  /// No description provided for @itineraryBlockWhat.
  ///
  /// In en, this message translates to:
  /// **'What'**
  String get itineraryBlockWhat;

  /// No description provided for @itineraryBlockWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get itineraryBlockWhen;

  /// No description provided for @itineraryBlockWhere.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get itineraryBlockWhere;

  /// No description provided for @itineraryBlockActual.
  ///
  /// In en, this message translates to:
  /// **'Planned / done'**
  String get itineraryBlockActual;

  /// No description provided for @itineraryFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get itineraryFieldTitle;

  /// No description provided for @itineraryFieldTime.
  ///
  /// In en, this message translates to:
  /// **'Time (HH:MM, optional)'**
  String get itineraryFieldTime;

  /// No description provided for @itineraryFieldZone.
  ///
  /// In en, this message translates to:
  /// **'Zone'**
  String get itineraryFieldZone;

  /// No description provided for @itineraryFieldNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get itineraryFieldNote;

  /// No description provided for @itineraryFieldActual.
  ///
  /// In en, this message translates to:
  /// **'Done instead (if it went differently)'**
  String get itineraryFieldActual;

  /// No description provided for @itinerarySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get itinerarySave;

  /// No description provided for @itineraryCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get itineraryCancel;

  /// No description provided for @itineraryDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get itineraryDelete;

  /// No description provided for @itineraryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the item?'**
  String get itineraryDeleteTitle;

  /// No description provided for @itineraryDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'«{name}» leaves the itinerary; the section element stays.'**
  String itineraryDeleteBody(String name);

  /// No description provided for @itineraryDeleteLegsBody.
  ///
  /// In en, this message translates to:
  /// **'Every part of this transport (departure, stops and arrival) leaves the itinerary; the transport stays in its section.'**
  String get itineraryDeleteLegsBody;

  /// No description provided for @itineraryPartDeparture.
  ///
  /// In en, this message translates to:
  /// **'Departure from {place}'**
  String itineraryPartDeparture(String place);

  /// No description provided for @itineraryPartStop.
  ///
  /// In en, this message translates to:
  /// **'Stop in {place}'**
  String itineraryPartStop(String place);

  /// No description provided for @itineraryPartArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival in {place}'**
  String itineraryPartArrival(String place);

  /// No description provided for @itineraryPartCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in {place}'**
  String itineraryPartCheckIn(String place);

  /// No description provided for @itineraryPartCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Check-out {place}'**
  String itineraryPartCheckOut(String place);

  /// No description provided for @itineraryUntil.
  ///
  /// In en, this message translates to:
  /// **'until {day}'**
  String itineraryUntil(String day);

  /// No description provided for @itineraryDatesFromElement.
  ///
  /// In en, this message translates to:
  /// **'Day and time come from the linked element: change them in its section and they update here by themselves.'**
  String get itineraryDatesFromElement;

  /// No description provided for @itineraryMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get itineraryMoveUp;

  /// No description provided for @itineraryMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get itineraryMoveDown;

  /// No description provided for @itineraryAddNew.
  ///
  /// In en, this message translates to:
  /// **'New (open the section editor)'**
  String get itineraryAddNew;

  /// No description provided for @itineraryAddThis.
  ///
  /// In en, this message translates to:
  /// **'Add to the itinerary'**
  String get itineraryAddThis;

  /// No description provided for @itineraryActualLink.
  ///
  /// In en, this message translates to:
  /// **'Link an item'**
  String get itineraryActualLink;

  /// No description provided for @itineraryActualLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked item'**
  String get itineraryActualLinked;

  /// No description provided for @itineraryAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to the itinerary.'**
  String get itineraryAdded;

  /// No description provided for @itineraryOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get itineraryOpen;

  /// No description provided for @itineraryReorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get itineraryReorder;

  /// No description provided for @itineraryReorderDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get itineraryReorderDone;

  /// No description provided for @itineraryReorderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the items without a time. To move an item with a time, change its time.'**
  String get itineraryReorderHint;

  /// No description provided for @itineraryReorderFilters.
  ///
  /// In en, this message translates to:
  /// **'Remove the filters to reorder.'**
  String get itineraryReorderFilters;

  /// No description provided for @itineraryShare.
  ///
  /// In en, this message translates to:
  /// **'Share the day'**
  String get itineraryShare;

  /// No description provided for @itineraryShareHeader.
  ///
  /// In en, this message translates to:
  /// **'Plan for {date}'**
  String itineraryShareHeader(String date);

  /// No description provided for @itineraryFilterSection.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get itineraryFilterSection;

  /// No description provided for @itineraryFilterPerson.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get itineraryFilterPerson;

  /// No description provided for @itineraryFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get itineraryFilterStatus;

  /// No description provided for @itineraryFilterDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get itineraryFilterDay;

  /// No description provided for @itineraryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get itineraryAll;

  /// No description provided for @itineraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No item with these filters.'**
  String get itineraryEmpty;

  /// No description provided for @itineraryToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get itineraryToday;

  /// No description provided for @itineraryFieldEndTime.
  ///
  /// In en, this message translates to:
  /// **'End (HH:MM, optional)'**
  String get itineraryFieldEndTime;

  /// No description provided for @itineraryEmptyState.
  ///
  /// In en, this message translates to:
  /// **'You build the itinerary: add the items you want, one at a time, from the button below or from the section cards.'**
  String get itineraryEmptyState;

  /// No description provided for @itineraryKindStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get itineraryKindStay;

  /// No description provided for @itineraryKindTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get itineraryKindTransport;

  /// No description provided for @itineraryKindReservation.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get itineraryKindReservation;

  /// No description provided for @itineraryKindRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get itineraryKindRestaurant;

  /// No description provided for @itineraryKindSavedPlace.
  ///
  /// In en, this message translates to:
  /// **'Saved place'**
  String get itineraryKindSavedPlace;

  /// No description provided for @itineraryKindBucket.
  ///
  /// In en, this message translates to:
  /// **'Bucket list'**
  String get itineraryKindBucket;

  /// No description provided for @itineraryKindShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get itineraryKindShopping;

  /// No description provided for @itinerarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get itinerarySearchHint;

  /// No description provided for @itinerarySearchNone.
  ///
  /// In en, this message translates to:
  /// **'No element found in this section.'**
  String get itinerarySearchNone;

  /// No description provided for @itineraryAlreadyIn.
  ///
  /// In en, this message translates to:
  /// **'Already in the itinerary'**
  String get itineraryAlreadyIn;

  /// No description provided for @itineraryOutsideDates.
  ///
  /// In en, this message translates to:
  /// **'Outside the dates'**
  String get itineraryOutsideDates;

  /// No description provided for @itineraryOutsideDatesHint.
  ///
  /// In en, this message translates to:
  /// **'These items have a day outside the trip dates: open them and choose a day.'**
  String get itineraryOutsideDatesHint;

  /// No description provided for @itineraryNoDates.
  ///
  /// In en, this message translates to:
  /// **'The trip has no dates yet: set them to build the itinerary day by day.'**
  String get itineraryNoDates;

  /// No description provided for @itineraryNoDatesAction.
  ///
  /// In en, this message translates to:
  /// **'Set the dates'**
  String get itineraryNoDatesAction;

  /// No description provided for @mapOpenSection.
  ///
  /// In en, this message translates to:
  /// **'Open the section'**
  String get mapOpenSection;

  /// No description provided for @mapGoTo.
  ///
  /// In en, this message translates to:
  /// **'Take me to the item'**
  String get mapGoTo;

  /// No description provided for @mapFilterInItinerary.
  ///
  /// In en, this message translates to:
  /// **'In the itinerary'**
  String get mapFilterInItinerary;

  /// No description provided for @mapFilterInItineraryDim.
  ///
  /// In en, this message translates to:
  /// **'Dim those already added'**
  String get mapFilterInItineraryDim;

  /// No description provided for @mapLegend.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get mapLegend;

  /// No description provided for @mapLegendHint.
  ///
  /// In en, this message translates to:
  /// **'The kind comes from the section, the category and the name of the place.'**
  String get mapLegendHint;

  /// No description provided for @mapLegendRoutes.
  ///
  /// In en, this message translates to:
  /// **'Dashed line and numbers: order of the day, not a route'**
  String get mapLegendRoutes;

  /// No description provided for @mapLegendRoutesHint.
  ///
  /// In en, this message translates to:
  /// **'It joins the stops of each day in the itinerary order. For the real way, open the route on Google Maps.'**
  String get mapLegendRoutesHint;

  /// No description provided for @mapKindStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get mapKindStay;

  /// No description provided for @mapKindFlight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get mapKindFlight;

  /// No description provided for @mapKindTrain.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get mapKindTrain;

  /// No description provided for @mapKindBus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get mapKindBus;

  /// No description provided for @mapKindFerry.
  ///
  /// In en, this message translates to:
  /// **'Ferry'**
  String get mapKindFerry;

  /// No description provided for @mapKindCar.
  ///
  /// In en, this message translates to:
  /// **'Car and transfer'**
  String get mapKindCar;

  /// No description provided for @mapKindTransport.
  ///
  /// In en, this message translates to:
  /// **'Other transport'**
  String get mapKindTransport;

  /// No description provided for @mapKindTicket.
  ///
  /// In en, this message translates to:
  /// **'Ticket or entry'**
  String get mapKindTicket;

  /// No description provided for @mapKindTour.
  ///
  /// In en, this message translates to:
  /// **'Tour or excursion'**
  String get mapKindTour;

  /// No description provided for @mapKindRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant and food'**
  String get mapKindRestaurant;

  /// No description provided for @mapKindTemple.
  ///
  /// In en, this message translates to:
  /// **'Temple, shrine or church'**
  String get mapKindTemple;

  /// No description provided for @mapKindMuseum.
  ///
  /// In en, this message translates to:
  /// **'Museum or gallery'**
  String get mapKindMuseum;

  /// No description provided for @mapKindPark.
  ///
  /// In en, this message translates to:
  /// **'Park, garden and nature'**
  String get mapKindPark;

  /// No description provided for @mapKindSight.
  ///
  /// In en, this message translates to:
  /// **'Sight'**
  String get mapKindSight;

  /// No description provided for @mapKindShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get mapKindShopping;

  /// No description provided for @mapKindNightlife.
  ///
  /// In en, this message translates to:
  /// **'Nightlife'**
  String get mapKindNightlife;

  /// No description provided for @mapKindCity.
  ///
  /// In en, this message translates to:
  /// **'City or area'**
  String get mapKindCity;

  /// No description provided for @mapKindExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience or event'**
  String get mapKindExperience;

  /// No description provided for @mapKindPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get mapKindPlace;

  /// No description provided for @mapKindFree.
  ///
  /// In en, this message translates to:
  /// **'Free item'**
  String get mapKindFree;

  /// No description provided for @mapOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get mapOpenMaps;

  /// No description provided for @mapPlaces.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}}'**
  String mapPlaces(int count);

  /// No description provided for @mapNorth.
  ///
  /// In en, this message translates to:
  /// **'North up'**
  String get mapNorth;

  /// No description provided for @mapWithoutPosition.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 without a position} other{{count} without a position}}'**
  String mapWithoutPosition(int count);

  /// No description provided for @mapMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Without a position'**
  String get mapMissingTitle;

  /// No description provided for @mapMissingHint.
  ///
  /// In en, this message translates to:
  /// **'These items are not on the map because they have no place. Tap to open the section and add one.'**
  String get mapMissingHint;

  /// No description provided for @mapError.
  ///
  /// In en, this message translates to:
  /// **'Map not available now.'**
  String get mapError;

  /// No description provided for @mapNearMe.
  ///
  /// In en, this message translates to:
  /// **'Near me'**
  String get mapNearMe;

  /// No description provided for @mapNearYou.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get mapNearYou;

  /// No description provided for @mapNearFromBucket.
  ///
  /// In en, this message translates to:
  /// **'From the bucket list'**
  String get mapNearFromBucket;

  /// No description provided for @mapNearWalk.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min on foot'**
  String mapNearWalk(int minutes);

  /// No description provided for @mapNearGo.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get mapNearGo;

  /// No description provided for @mapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The whole trip on one map'**
  String get mapSubtitle;

  /// No description provided for @mapSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a place of the trip'**
  String get mapSearchHint;

  /// No description provided for @mapDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get mapDirections;

  /// No description provided for @mapNearNoPosition.
  ///
  /// In en, this message translates to:
  /// **'Position not available: check the browser permission.'**
  String get mapNearNoPosition;

  /// No description provided for @mapNearEmpty.
  ///
  /// In en, this message translates to:
  /// **'No place with a position in the trip.'**
  String get mapNearEmpty;

  /// No description provided for @mapRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get mapRetry;

  /// No description provided for @settingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsSupportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Report a problem, suggest an idea, contacts'**
  String get settingsSupportSubtitle;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportTitle;

  /// No description provided for @supportReportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get supportReportProblem;

  /// No description provided for @supportReportProblemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Write what does not work'**
  String get supportReportProblemSubtitle;

  /// No description provided for @supportSuggestIdea.
  ///
  /// In en, this message translates to:
  /// **'Suggest an idea'**
  String get supportSuggestIdea;

  /// No description provided for @supportSuggestIdeaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What you would like in the app'**
  String get supportSuggestIdeaSubtitle;

  /// No description provided for @supportCompliance.
  ///
  /// In en, this message translates to:
  /// **'Compliance and rules'**
  String get supportCompliance;

  /// No description provided for @supportComplianceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The rules we follow and how'**
  String get supportComplianceSubtitle;

  /// No description provided for @supportContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get supportContacts;

  /// No description provided for @supportContactsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Write us an email at the support address'**
  String get supportContactsSubtitle;

  /// No description provided for @supportEmailBugSubject.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu Trip: problem report'**
  String get supportEmailBugSubject;

  /// No description provided for @supportEmailIdeaSubject.
  ///
  /// In en, this message translates to:
  /// **'Amaterasu Trip: an idea'**
  String get supportEmailIdeaSubject;

  /// No description provided for @supportEmailBugBody.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem here: what you were doing, what you expected and what happened.\n\n\n---\nVersion {version} (build {build}) · language {language}'**
  String supportEmailBugBody(String version, String build, String language);

  /// No description provided for @supportEmailIdeaBody.
  ///
  /// In en, this message translates to:
  /// **'Write your idea here: what you would like to do and in which section.\n\n\n---\nVersion {version} (build {build}) · language {language}'**
  String supportEmailIdeaBody(String version, String build, String language);

  /// No description provided for @supportNoTracking.
  ///
  /// In en, this message translates to:
  /// **'No automatic error log and no usage statistics: only what you write reaches us.'**
  String get supportNoTracking;

  /// No description provided for @faqGroup1.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get faqGroup1;

  /// No description provided for @faqQ1.
  ///
  /// In en, this message translates to:
  /// **'How do I create a trip?'**
  String get faqQ1;

  /// No description provided for @faqA1.
  ///
  /// In en, this message translates to:
  /// **'Go to Trips and tap \"New trip\". Choose name, dates and destination: you can add the rest whenever you like.'**
  String get faqA1;

  /// No description provided for @faqQ2.
  ///
  /// In en, this message translates to:
  /// **'What are Before, During and After?'**
  String get faqQ2;

  /// No description provided for @faqA2.
  ///
  /// In en, this message translates to:
  /// **'They are the phases of the trip, set by its dates. The trip Home changes: before it helps you get ready, during it shows the day, after it gathers your memories.'**
  String get faqA2;

  /// No description provided for @faqQ3.
  ///
  /// In en, this message translates to:
  /// **'How do I sign in?'**
  String get faqQ3;

  /// No description provided for @faqA3.
  ///
  /// In en, this message translates to:
  /// **'With your email and a password, or with your Google account.'**
  String get faqA3;

  /// No description provided for @faqQ4.
  ///
  /// In en, this message translates to:
  /// **'Can I change the language?'**
  String get faqQ4;

  /// No description provided for @faqA4.
  ///
  /// In en, this message translates to:
  /// **'Yes, in Settings > Language: Italian or English.'**
  String get faqA4;

  /// No description provided for @faqGroup2.
  ///
  /// In en, this message translates to:
  /// **'Trip and group'**
  String get faqGroup2;

  /// No description provided for @faqQ5.
  ///
  /// In en, this message translates to:
  /// **'How do I invite the group?'**
  String get faqQ5;

  /// No description provided for @faqA5.
  ///
  /// In en, this message translates to:
  /// **'Open the trip settings, then Travellers and \"Invite traveller\". Share the private link with whoever you want. You can revoke it or create a new one.'**
  String get faqA5;

  /// No description provided for @faqQ6.
  ///
  /// In en, this message translates to:
  /// **'Who can edit the trip?'**
  String get faqQ6;

  /// No description provided for @faqA6.
  ///
  /// In en, this message translates to:
  /// **'Every traveller can add and edit the contents. Only the organizer can delete the trip.'**
  String get faqA6;

  /// No description provided for @faqQ7.
  ///
  /// In en, this message translates to:
  /// **'How do I leave a trip?'**
  String get faqQ7;

  /// No description provided for @faqA7.
  ///
  /// In en, this message translates to:
  /// **'In Travellers tap your name and then \"Leave trip\". The organizer cannot leave: they can delete the trip.'**
  String get faqA7;

  /// No description provided for @faqQ8.
  ///
  /// In en, this message translates to:
  /// **'Does the app give directions?'**
  String get faqQ8;

  /// No description provided for @faqA8.
  ///
  /// In en, this message translates to:
  /// **'No. Tapping \"Directions\" or \"Open in Maps\" opens Google Maps with the route.'**
  String get faqA8;

  /// No description provided for @faqGroup3.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get faqGroup3;

  /// No description provided for @faqQ9.
  ///
  /// In en, this message translates to:
  /// **'What is the difference between group and personal expenses?'**
  String get faqQ9;

  /// No description provided for @faqA9.
  ///
  /// In en, this message translates to:
  /// **'Group expenses are split among the travellers and everyone sees them. Personal ones are visible only to you.'**
  String get faqA9;

  /// No description provided for @faqQ10.
  ///
  /// In en, this message translates to:
  /// **'How do I settle up?'**
  String get faqQ10;

  /// No description provided for @faqA10.
  ///
  /// In en, this message translates to:
  /// **'In Expenses tap \"Balances\": you see who owes whom. When someone has paid you, even outside the app, tap \"Mark as paid\".'**
  String get faqA10;

  /// No description provided for @faqQ11.
  ///
  /// In en, this message translates to:
  /// **'Can I use different currencies?'**
  String get faqQ11;

  /// No description provided for @faqA11.
  ///
  /// In en, this message translates to:
  /// **'Yes. Each expense stays in its own currency. Converted amounts are only a guide and do not change the expense.'**
  String get faqA11;

  /// No description provided for @faqQ12.
  ///
  /// In en, this message translates to:
  /// **'Who sees my personal expenses?'**
  String get faqQ12;

  /// No description provided for @faqA12.
  ///
  /// In en, this message translates to:
  /// **'Only you. The others see neither the amount nor the title.'**
  String get faqA12;

  /// No description provided for @faqQ20.
  ///
  /// In en, this message translates to:
  /// **'Why is a change pending?'**
  String get faqQ20;

  /// No description provided for @faqA20.
  ///
  /// In en, this message translates to:
  /// **'When someone changes a group expense, the people involved can reject the change. If nobody rejects it within 3 days, the change can be applied. The organizer can decide sooner: \"Apply now\" or \"Reject\".'**
  String get faqA20;

  /// No description provided for @faqGroup4.
  ///
  /// In en, this message translates to:
  /// **'Account and privacy'**
  String get faqGroup4;

  /// No description provided for @faqQ13.
  ///
  /// In en, this message translates to:
  /// **'Where is my data?'**
  String get faqQ13;

  /// No description provided for @faqA13.
  ///
  /// In en, this message translates to:
  /// **'On protected Google Firebase servers. We only save what you write.'**
  String get faqA13;

  /// No description provided for @faqQ14.
  ///
  /// In en, this message translates to:
  /// **'How do I download my data?'**
  String get faqQ14;

  /// No description provided for @faqA14.
  ///
  /// In en, this message translates to:
  /// **'In Settings > Privacy > Data export: you get a single file with your profile and your trips\' data.'**
  String get faqA14;

  /// No description provided for @faqQ15.
  ///
  /// In en, this message translates to:
  /// **'How do I delete my account?'**
  String get faqQ15;

  /// No description provided for @faqA15.
  ///
  /// In en, this message translates to:
  /// **'In Settings > Account > Delete account. First delete the trips you organize; you leave the others automatically.'**
  String get faqA15;

  /// No description provided for @faqQ16.
  ///
  /// In en, this message translates to:
  /// **'Do you collect statistics about me?'**
  String get faqQ16;

  /// No description provided for @faqA16.
  ///
  /// In en, this message translates to:
  /// **'No. The app uses no usage statistics and no profiling cookies.'**
  String get faqA16;

  /// No description provided for @faqGroup5.
  ///
  /// In en, this message translates to:
  /// **'Problems'**
  String get faqGroup5;

  /// No description provided for @faqQ17.
  ///
  /// In en, this message translates to:
  /// **'What works without a connection?'**
  String get faqQ17;

  /// No description provided for @faqA17.
  ///
  /// In en, this message translates to:
  /// **'The Google map and the place photos need a connection. For the rest, try again as soon as you are back online.'**
  String get faqA17;

  /// No description provided for @faqA17Offline.
  ///
  /// In en, this message translates to:
  /// **'The trips you opened stay on the device and can be viewed offline, as long as the page stays open. The Google map and the place photos need a connection. You can see and remove the saved trips in Settings > Data and offline.'**
  String get faqA17Offline;

  /// No description provided for @faqQ18.
  ///
  /// In en, this message translates to:
  /// **'How do I report a problem?'**
  String get faqQ18;

  /// No description provided for @faqA18.
  ///
  /// In en, this message translates to:
  /// **'In Support tap \"Report a problem\": your email app opens with the version already filled in.'**
  String get faqA18;

  /// No description provided for @faqQ19.
  ///
  /// In en, this message translates to:
  /// **'How do I suggest an idea?'**
  String get faqQ19;

  /// No description provided for @faqA19.
  ///
  /// In en, this message translates to:
  /// **'In Support tap \"Suggest an idea\": your email app opens.'**
  String get faqA19;

  /// No description provided for @supportFaqSearch.
  ///
  /// In en, this message translates to:
  /// **'Search the questions'**
  String get supportFaqSearch;

  /// No description provided for @supportFaqNone.
  ///
  /// In en, this message translates to:
  /// **'No question found.'**
  String get supportFaqNone;

  /// No description provided for @supportFaqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get supportFaqTitle;

  /// No description provided for @supportWriteUs.
  ///
  /// In en, this message translates to:
  /// **'Write to us'**
  String get supportWriteUs;

  /// No description provided for @supportComplianceApplies.
  ///
  /// In en, this message translates to:
  /// **'Applies to us'**
  String get supportComplianceApplies;

  /// No description provided for @supportComplianceYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get supportComplianceYes;

  /// No description provided for @supportComplianceNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get supportComplianceNo;

  /// No description provided for @supportCompliancePartial.
  ///
  /// In en, this message translates to:
  /// **'Partly'**
  String get supportCompliancePartial;

  /// No description provided for @supportComplianceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Principles we apply, not a certification nor legal advice. Last check: {date}. Points «to be verified» have not been confirmed.'**
  String supportComplianceDisclaimer(String date);

  /// No description provided for @complianceTitle.
  ///
  /// In en, this message translates to:
  /// **'Rules we comply with'**
  String get complianceTitle;

  /// No description provided for @complianceDetails.
  ///
  /// In en, this message translates to:
  /// **'Details and sources'**
  String get complianceDetails;

  /// No description provided for @complianceNotNeeded.
  ///
  /// In en, this message translates to:
  /// **'Not needed'**
  String get complianceNotNeeded;

  /// No description provided for @complianceInPart.
  ///
  /// In en, this message translates to:
  /// **'Partly'**
  String get complianceInPart;

  /// No description provided for @complianceGdpr.
  ///
  /// In en, this message translates to:
  /// **'GDPR'**
  String get complianceGdpr;

  /// No description provided for @complianceGdprWhy.
  ///
  /// In en, this message translates to:
  /// **'Data in the European Union, only what you write.'**
  String get complianceGdprWhy;

  /// No description provided for @complianceRights.
  ///
  /// In en, this message translates to:
  /// **'Your rights'**
  String get complianceRights;

  /// No description provided for @complianceRightsWhy.
  ///
  /// In en, this message translates to:
  /// **'See, correct, export to a file and delete your data from the app.'**
  String get complianceRightsWhy;

  /// No description provided for @complianceCookies.
  ///
  /// In en, this message translates to:
  /// **'Cookies (ePrivacy)'**
  String get complianceCookies;

  /// No description provided for @complianceCookiesWhy.
  ///
  /// In en, this message translates to:
  /// **'No profiling cookies; the reCAPTCHA ones are still to be checked.'**
  String get complianceCookiesWhy;

  /// No description provided for @complianceAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility (EAA)'**
  String get complianceAccessibility;

  /// No description provided for @complianceAccessibilityWhy.
  ///
  /// In en, this message translates to:
  /// **'Bigger text, bold, a dyslexia-friendly font and fewer animations; a full check is still to do.'**
  String get complianceAccessibilityWhy;

  /// No description provided for @compliancePayments.
  ///
  /// In en, this message translates to:
  /// **'Payments (PSD2)'**
  String get compliancePayments;

  /// No description provided for @compliancePaymentsWhy.
  ///
  /// In en, this message translates to:
  /// **'The app does not move money: it only records expenses.'**
  String get compliancePaymentsWhy;

  /// No description provided for @complianceMinors.
  ///
  /// In en, this message translates to:
  /// **'Minors (Italian Privacy Code)'**
  String get complianceMinors;

  /// No description provided for @complianceMinorsWhy.
  ///
  /// In en, this message translates to:
  /// **'The app does not ask for age: to check whether a minimum age is needed.'**
  String get complianceMinorsWhy;

  /// No description provided for @complianceTerms.
  ///
  /// In en, this message translates to:
  /// **'Policy and terms'**
  String get complianceTerms;

  /// No description provided for @complianceTermsWhy.
  ///
  /// In en, this message translates to:
  /// **'The privacy policy is online; the terms of use are still to be written.'**
  String get complianceTermsWhy;

  /// No description provided for @complianceFirebase.
  ///
  /// In en, this message translates to:
  /// **'Firebase and Google Cloud'**
  String get complianceFirebase;

  /// No description provided for @complianceFirebaseWhy.
  ///
  /// In en, this message translates to:
  /// **'Security rules proven by tests, servers in Europe.'**
  String get complianceFirebaseWhy;

  /// No description provided for @complianceMaps.
  ///
  /// In en, this message translates to:
  /// **'Google Maps'**
  String get complianceMaps;

  /// No description provided for @complianceMapsWhy.
  ///
  /// In en, this message translates to:
  /// **'Photos are never saved; phone and website saved in your fields: to check.'**
  String get complianceMapsWhy;

  /// No description provided for @complianceDrive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get complianceDrive;

  /// No description provided for @complianceDriveWhy.
  ///
  /// In en, this message translates to:
  /// **'Only the files the app creates; Google\'s review is still to do before launch.'**
  String get complianceDriveWhy;

  /// No description provided for @complianceOpenData.
  ///
  /// In en, this message translates to:
  /// **'Open data'**
  String get complianceOpenData;

  /// No description provided for @complianceOpenDataWhy.
  ///
  /// In en, this message translates to:
  /// **'Weather, Country info and rates with source and licence shown.'**
  String get complianceOpenDataWhy;

  /// No description provided for @complianceCfr.
  ///
  /// In en, this message translates to:
  /// **'21 CFR Part 11'**
  String get complianceCfr;

  /// No description provided for @complianceCfrWhy.
  ///
  /// In en, this message translates to:
  /// **'Only the inspiration for the Audit Trail, not a rule for us.'**
  String get complianceCfrWhy;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Text, units, dates and currencies'**
  String get settingsAppearanceSubtitle;

  /// No description provided for @appearanceTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get appearanceTextSize;

  /// No description provided for @appearanceUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get appearanceUnits;

  /// No description provided for @appearanceUnitsKm.
  ///
  /// In en, this message translates to:
  /// **'Kilometres'**
  String get appearanceUnitsKm;

  /// No description provided for @appearanceUnitsMi.
  ///
  /// In en, this message translates to:
  /// **'Miles'**
  String get appearanceUnitsMi;

  /// No description provided for @appearanceDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get appearanceDateFormat;

  /// No description provided for @appearanceDateLocale.
  ///
  /// In en, this message translates to:
  /// **'Like the language'**
  String get appearanceDateLocale;

  /// No description provided for @appearanceTimeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time format'**
  String get appearanceTimeFormat;

  /// No description provided for @appearanceTime24.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get appearanceTime24;

  /// No description provided for @appearanceTime12.
  ///
  /// In en, this message translates to:
  /// **'12 hours (AM/PM)'**
  String get appearanceTime12;

  /// No description provided for @appearanceCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get appearanceCurrencies;

  /// No description provided for @appearanceIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose how the app shows texts, units, dates, times and amounts. The choices apply on this device and in your profile; saved amounts do not change.'**
  String get appearanceIntro;

  /// No description provided for @appearanceDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get appearanceDateTime;

  /// No description provided for @appearanceCurrenciesSummary.
  ///
  /// In en, this message translates to:
  /// **'New items: {entry} · Display: {shown}'**
  String appearanceCurrenciesSummary(String entry, String shown);

  /// No description provided for @appearanceDefaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency for new entries'**
  String get appearanceDefaultCurrency;

  /// No description provided for @appearanceDisplayCurrency.
  ///
  /// In en, this message translates to:
  /// **'Display currency'**
  String get appearanceDisplayCurrency;

  /// No description provided for @appearanceCurrencyTrip.
  ///
  /// In en, this message translates to:
  /// **'the trip\'s'**
  String get appearanceCurrencyTrip;

  /// No description provided for @appearanceDisplayOriginal.
  ///
  /// In en, this message translates to:
  /// **'the original one'**
  String get appearanceDisplayOriginal;

  /// No description provided for @appearanceDisplayFollows.
  ///
  /// In en, this message translates to:
  /// **'like new entries ({currency})'**
  String appearanceDisplayFollows(String currency);

  /// No description provided for @appearanceCurrencyAuto.
  ///
  /// In en, this message translates to:
  /// **'Back to the automatic value'**
  String get appearanceCurrencyAuto;

  /// No description provided for @settingsSupportV2.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupportV2;

  /// No description provided for @settingsSupportSubV2.
  ///
  /// In en, this message translates to:
  /// **'Questions and reports'**
  String get settingsSupportSubV2;

  /// No description provided for @settingsAppearanceSubV2.
  ///
  /// In en, this message translates to:
  /// **'Theme, dates and currencies'**
  String get settingsAppearanceSubV2;

  /// No description provided for @settingsDataOfflineSubV2.
  ///
  /// In en, this message translates to:
  /// **'Trips available offline'**
  String get settingsDataOfflineSubV2;

  /// No description provided for @appearanceTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get appearanceTheme;

  /// No description provided for @appearanceThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceThemeDark;

  /// No description provided for @appearanceThemeSoon.
  ///
  /// In en, this message translates to:
  /// **'The light theme and \"Same as system\" will come later: for now Amaterasu Trip is dark only.'**
  String get appearanceThemeSoon;

  /// No description provided for @appearanceCurrenciesSummaryV2.
  ///
  /// In en, this message translates to:
  /// **'New expenses in {entry}, amounts shown in {shown}'**
  String appearanceCurrenciesSummaryV2(Object entry, Object shown);

  /// No description provided for @appearanceCurrencyTripShort.
  ///
  /// In en, this message translates to:
  /// **'the trip currency'**
  String get appearanceCurrencyTripShort;

  /// No description provided for @appearanceDisplayOriginalShort.
  ///
  /// In en, this message translates to:
  /// **'their original currency'**
  String get appearanceDisplayOriginalShort;

  /// No description provided for @dataPageIntro.
  ///
  /// In en, this message translates to:
  /// **'Downloaded trips open even without a connection. Google maps and photos need to be online.'**
  String get dataPageIntro;

  /// No description provided for @dataGroupOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get dataGroupOffline;

  /// No description provided for @appearanceOriginalsUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Original amounts stay unchanged: the display currency only changes how you see them.'**
  String get appearanceOriginalsUnchanged;

  /// No description provided for @appearanceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Choice saved on this device, but not in the profile. Try again later.'**
  String get appearanceSaveFailed;

  /// No description provided for @appearancePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get appearancePreview;

  /// No description provided for @appearancePreviewLine.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time} · {distance} on foot'**
  String appearancePreviewLine(String date, String time, String distance);

  /// No description provided for @appearanceCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get appearanceCancel;

  /// No description provided for @appearanceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get appearanceConfirm;

  /// No description provided for @appearancePending.
  ///
  /// In en, this message translates to:
  /// **'Choices apply after Confirm.'**
  String get appearancePending;

  /// No description provided for @sectionsCategories.
  ///
  /// In en, this message translates to:
  /// **'Custom categories'**
  String get sectionsCategories;

  /// No description provided for @sectionsCategoryNew.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get sectionsCategoryNew;

  /// No description provided for @sectionsCategoryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add the category'**
  String get sectionsCategoryAdd;

  /// No description provided for @sectionsCategoriesFull.
  ///
  /// In en, this message translates to:
  /// **'At most 5 categories'**
  String get sectionsCategoriesFull;

  /// No description provided for @sectionsCategoriesUsed.
  ///
  /// In en, this message translates to:
  /// **'Already used in the trip'**
  String get sectionsCategoriesUsed;

  /// No description provided for @sectionsFilterCustomCategory.
  ///
  /// In en, this message translates to:
  /// **'Custom category'**
  String get sectionsFilterCustomCategory;

  /// No description provided for @zoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get zoneLabel;

  /// No description provided for @zoneNone.
  ///
  /// In en, this message translates to:
  /// **'choose the city'**
  String get zoneNone;

  /// No description provided for @zoneRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the time zone'**
  String get zoneRemove;

  /// No description provided for @zoneSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Time zone of the city'**
  String get zoneSheetTitle;

  /// No description provided for @zoneSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Write a city, e.g. venice'**
  String get zoneSearchHint;

  /// No description provided for @zoneSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get zoneSearch;

  /// No description provided for @zoneNoResults.
  ///
  /// In en, this message translates to:
  /// **'No city found.'**
  String get zoneNoResults;

  /// No description provided for @zoneSearchError.
  ///
  /// In en, this message translates to:
  /// **'Search not available now. Try again later.'**
  String get zoneSearchError;

  /// No description provided for @zoneLocalTime.
  ///
  /// In en, this message translates to:
  /// **'{place}, local time {time}'**
  String zoneLocalTime(String place, String time);

  /// No description provided for @whatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new in version {version}'**
  String whatsNewTitle(String version);

  /// No description provided for @whatsNewOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get whatsNewOk;

  /// No description provided for @versionsTitle.
  ///
  /// In en, this message translates to:
  /// **'All versions'**
  String get versionsTitle;

  /// No description provided for @versionsOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to see all versions'**
  String get versionsOpen;

  /// No description provided for @commonLinksInvalid.
  ///
  /// In en, this message translates to:
  /// **'Useful links: write addresses starting with http:// or https:// (at most 10).'**
  String get commonLinksInvalid;

  /// No description provided for @commonLinkCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get commonLinkCopy;

  /// No description provided for @commonLinkOpen.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get commonLinkOpen;

  /// No description provided for @commonMapsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Maps.'**
  String get commonMapsOpenFailed;

  /// No description provided for @staysEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add hotels, apartments and other places to stay: dates, booking and links in one place.'**
  String get staysEmptyBody;

  /// No description provided for @staysAdd.
  ///
  /// In en, this message translates to:
  /// **'Add accommodation'**
  String get staysAdd;

  /// No description provided for @staysLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the accommodation.'**
  String get staysLoadError;

  /// No description provided for @staysStatusBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get staysStatusBooked;

  /// No description provided for @staysStatusToConfirm.
  ///
  /// In en, this message translates to:
  /// **'To be confirmed'**
  String get staysStatusToConfirm;

  /// No description provided for @staysStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get staysStatusCancelled;

  /// No description provided for @staysCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get staysCheckIn;

  /// No description provided for @staysCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Check-out'**
  String get staysCheckOut;

  /// No description provided for @staysNights.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Same day} =1{1 night} other{{count} nights}}'**
  String staysNights(int count);

  /// No description provided for @staysBookedVia.
  ///
  /// In en, this message translates to:
  /// **'Booked on {platform}'**
  String staysBookedVia(String platform);

  /// No description provided for @staysPlatformBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking.com'**
  String get staysPlatformBooking;

  /// No description provided for @staysPlatformAirbnb.
  ///
  /// In en, this message translates to:
  /// **'Airbnb'**
  String get staysPlatformAirbnb;

  /// No description provided for @staysPlatformPropertySite.
  ///
  /// In en, this message translates to:
  /// **'Property website'**
  String get staysPlatformPropertySite;

  /// No description provided for @staysPlatformAgency.
  ///
  /// In en, this message translates to:
  /// **'Agency'**
  String get staysPlatformAgency;

  /// No description provided for @staysPlatformOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get staysPlatformOther;

  /// No description provided for @staysConfirmationCode.
  ///
  /// In en, this message translates to:
  /// **'Code: {code}'**
  String staysConfirmationCode(String code);

  /// No description provided for @staysLinkBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get staysLinkBooking;

  /// No description provided for @staysLinkProperty.
  ///
  /// In en, this message translates to:
  /// **'Property website'**
  String get staysLinkProperty;

  /// No description provided for @staysOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get staysOpenMap;

  /// No description provided for @staysGuests.
  ///
  /// In en, this message translates to:
  /// **'Guests: {names}'**
  String staysGuests(String names);

  /// No description provided for @staysFormerGuest.
  ///
  /// In en, this message translates to:
  /// **'Former traveler'**
  String get staysFormerGuest;

  /// No description provided for @staysOverlapWarning.
  ///
  /// In en, this message translates to:
  /// **'{first} and {second} overlap in their dates.'**
  String staysOverlapWarning(String first, String second);

  /// No description provided for @staysEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get staysEdit;

  /// No description provided for @staysDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get staysDelete;

  /// No description provided for @staysDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this accommodation?'**
  String get staysDeleteTitle;

  /// No description provided for @staysDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will be deleted for all travelers. If the booking was only cancelled, set the status to \"Cancelled\" instead.'**
  String staysDeleteBody(String name);

  /// No description provided for @staysDeleted.
  ///
  /// In en, this message translates to:
  /// **'Accommodation deleted.'**
  String get staysDeleted;

  /// No description provided for @staysDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete the accommodation.'**
  String get staysDeleteError;

  /// No description provided for @staysCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get staysCancel;

  /// No description provided for @staysEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New accommodation'**
  String get staysEditorNewTitle;

  /// No description provided for @staysEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit accommodation'**
  String get staysEditorEditTitle;

  /// No description provided for @staysSectionPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get staysSectionPlace;

  /// No description provided for @staysSectionDates.
  ///
  /// In en, this message translates to:
  /// **'Dates and times'**
  String get staysSectionDates;

  /// No description provided for @staysSectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get staysSectionStatus;

  /// No description provided for @staysSectionType.
  ///
  /// In en, this message translates to:
  /// **'Type of stay'**
  String get staysSectionType;

  /// No description provided for @staysTypeHotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get staysTypeHotel;

  /// No description provided for @staysTypeBnb.
  ///
  /// In en, this message translates to:
  /// **'B&B'**
  String get staysTypeBnb;

  /// No description provided for @staysTypeApartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get staysTypeApartment;

  /// No description provided for @staysTypeHostel.
  ///
  /// In en, this message translates to:
  /// **'Hostel'**
  String get staysTypeHostel;

  /// No description provided for @staysTypeCamping.
  ///
  /// In en, this message translates to:
  /// **'Campsite'**
  String get staysTypeCamping;

  /// No description provided for @staysTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get staysTypeOther;

  /// No description provided for @staysSectionContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get staysSectionContacts;

  /// No description provided for @staysPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get staysPhone;

  /// No description provided for @staysEmail.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get staysEmail;

  /// No description provided for @staysErrPhone.
  ///
  /// In en, this message translates to:
  /// **'The phone can contain only digits, spaces and + ( ) . / - (4 to 40 characters).'**
  String get staysErrPhone;

  /// No description provided for @staysErrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, for example name@example.com.'**
  String get staysErrEmail;

  /// No description provided for @staysContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get staysContact;

  /// No description provided for @staysContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact {name}'**
  String staysContactTitle(String name);

  /// No description provided for @placesContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get placesContactPhone;

  /// No description provided for @placesContactEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get placesContactEmail;

  /// No description provided for @placesContactWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get placesContactWebsite;

  /// No description provided for @placesContactCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get placesContactCall;

  /// No description provided for @placesContactWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get placesContactWrite;

  /// No description provided for @placesContactOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get placesContactOpen;

  /// No description provided for @placesContactCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get placesContactCopy;

  /// No description provided for @placesContactCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to the clipboard.'**
  String get placesContactCopied;

  /// No description provided for @placesContactOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the app. You can copy the details.'**
  String get placesContactOpenFailed;

  /// No description provided for @placesContactClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get placesContactClose;

  /// No description provided for @placesPhotoPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous photo'**
  String get placesPhotoPrevious;

  /// No description provided for @placesPhotoNext.
  ///
  /// In en, this message translates to:
  /// **'Next photo'**
  String get placesPhotoNext;

  /// No description provided for @staysFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get staysFilters;

  /// No description provided for @staysFiltersActive.
  ///
  /// In en, this message translates to:
  /// **'Filters ({count})'**
  String staysFiltersActive(int count);

  /// No description provided for @staysFiltersShown.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total}'**
  String staysFiltersShown(int shown, int total);

  /// No description provided for @staysFiltersClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get staysFiltersClear;

  /// No description provided for @staysFiltersDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get staysFiltersDone;

  /// No description provided for @staysFilterWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get staysFilterWhen;

  /// No description provided for @staysFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get staysFilterAll;

  /// No description provided for @staysFilterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get staysFilterUpcoming;

  /// No description provided for @staysFilterPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get staysFilterPast;

  /// No description provided for @staysSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get staysSortTitle;

  /// No description provided for @staysSortAsc.
  ///
  /// In en, this message translates to:
  /// **'Check-in: earliest first'**
  String get staysSortAsc;

  /// No description provided for @staysSortDesc.
  ///
  /// In en, this message translates to:
  /// **'Check-in: latest first'**
  String get staysSortDesc;

  /// No description provided for @staysNoMatchBody.
  ///
  /// In en, this message translates to:
  /// **'Try changing or clearing the filters to see the other stays.'**
  String get staysNoMatchBody;

  /// No description provided for @staysViewCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get staysViewCards;

  /// No description provided for @staysViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get staysViewList;

  /// No description provided for @staysViewDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get staysViewDetails;

  /// No description provided for @staysExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get staysExpense;

  /// No description provided for @staysSectionBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get staysSectionBooking;

  /// No description provided for @staysSectionGuests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get staysSectionGuests;

  /// No description provided for @staysSectionNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get staysSectionNotes;

  /// No description provided for @staysName.
  ///
  /// In en, this message translates to:
  /// **'Accommodation name'**
  String get staysName;

  /// No description provided for @placesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search on Google: name or address'**
  String get placesSearchHint;

  /// No description provided for @placesSearchButton.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get placesSearchButton;

  /// No description provided for @placesSearchError.
  ///
  /// In en, this message translates to:
  /// **'Search unavailable. Please retry.'**
  String get placesSearchError;

  /// No description provided for @placesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this place.'**
  String get placesLoadError;

  /// No description provided for @placesNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results.'**
  String get placesNoResults;

  /// No description provided for @placesLinked.
  ///
  /// In en, this message translates to:
  /// **'Place linked to Google Maps'**
  String get placesLinked;

  /// No description provided for @placesUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get placesUnlink;

  /// No description provided for @staysAddress.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get staysAddress;

  /// No description provided for @staysCity.
  ///
  /// In en, this message translates to:
  /// **'City (optional)'**
  String get staysCity;

  /// No description provided for @staysCountry.
  ///
  /// In en, this message translates to:
  /// **'Country (optional)'**
  String get staysCountry;

  /// No description provided for @staysCheckInDay.
  ///
  /// In en, this message translates to:
  /// **'Check-in day'**
  String get staysCheckInDay;

  /// No description provided for @staysCheckOutDay.
  ///
  /// In en, this message translates to:
  /// **'Check-out day'**
  String get staysCheckOutDay;

  /// No description provided for @staysCheckInTime.
  ///
  /// In en, this message translates to:
  /// **'Check-in time'**
  String get staysCheckInTime;

  /// No description provided for @staysCheckOutTime.
  ///
  /// In en, this message translates to:
  /// **'Check-out time'**
  String get staysCheckOutTime;

  /// No description provided for @staysTimeNone.
  ///
  /// In en, this message translates to:
  /// **'No time set'**
  String get staysTimeNone;

  /// No description provided for @staysTimeClear.
  ///
  /// In en, this message translates to:
  /// **'Remove time'**
  String get staysTimeClear;

  /// No description provided for @staysBookedViaLabel.
  ///
  /// In en, this message translates to:
  /// **'Booked on (optional)'**
  String get staysBookedViaLabel;

  /// No description provided for @staysBookedViaNone.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get staysBookedViaNone;

  /// No description provided for @staysBookedViaOther.
  ///
  /// In en, this message translates to:
  /// **'Which platform?'**
  String get staysBookedViaOther;

  /// No description provided for @staysBookingUrl.
  ///
  /// In en, this message translates to:
  /// **'Booking link (optional)'**
  String get staysBookingUrl;

  /// No description provided for @staysInfoBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get staysInfoBooking;

  /// No description provided for @staysPropertyUrl.
  ///
  /// In en, this message translates to:
  /// **'Property website link (optional)'**
  String get staysPropertyUrl;

  /// No description provided for @staysCode.
  ///
  /// In en, this message translates to:
  /// **'Confirmation code (optional)'**
  String get staysCode;

  /// No description provided for @staysGuestsHint.
  ///
  /// In en, this message translates to:
  /// **'Who sleeps here (optional)'**
  String get staysGuestsHint;

  /// No description provided for @staysNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get staysNotes;

  /// No description provided for @staysSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get staysSave;

  /// No description provided for @staysSaved.
  ///
  /// In en, this message translates to:
  /// **'Accommodation saved.'**
  String get staysSaved;

  /// No description provided for @staysSaveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the accommodation. Check your connection and try again.'**
  String get staysSaveError;

  /// No description provided for @staysErrName.
  ///
  /// In en, this message translates to:
  /// **'Enter the accommodation name.'**
  String get staysErrName;

  /// No description provided for @staysErrTooLong.
  ///
  /// In en, this message translates to:
  /// **'Text too long (maximum {max} characters).'**
  String staysErrTooLong(int max);

  /// No description provided for @staysErrDates.
  ///
  /// In en, this message translates to:
  /// **'Check-out cannot be before check-in.'**
  String get staysErrDates;

  /// No description provided for @staysErrTime.
  ///
  /// In en, this message translates to:
  /// **'Invalid time.'**
  String get staysErrTime;

  /// No description provided for @staysErrCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Invalid place coordinates.'**
  String get staysErrCoordinates;

  /// No description provided for @staysErrOther.
  ///
  /// In en, this message translates to:
  /// **'Enter where it was booked.'**
  String get staysErrOther;

  /// No description provided for @staysErrLink.
  ///
  /// In en, this message translates to:
  /// **'The link must start with http:// or https:// and contain no spaces.'**
  String get staysErrLink;

  /// No description provided for @staysErrGuests.
  ///
  /// In en, this message translates to:
  /// **'At most 50 guests.'**
  String get staysErrGuests;

  /// No description provided for @staysErrExpense.
  ///
  /// In en, this message translates to:
  /// **'Invalid linked expense.'**
  String get staysErrExpense;

  /// No description provided for @staysErrCost.
  ///
  /// In en, this message translates to:
  /// **'Invalid expected cost: enter an amount above zero in the currency format.'**
  String get staysErrCost;

  /// No description provided for @staysErrExtras.
  ///
  /// In en, this message translates to:
  /// **'Arrival, access or tax: check the data (time, amount, people from 1 to 50).'**
  String get staysErrExtras;

  /// No description provided for @staysSectionArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival, access and tax'**
  String get staysSectionArrival;

  /// No description provided for @staysLateArrival.
  ///
  /// In en, this message translates to:
  /// **'Late arrival (time)'**
  String get staysLateArrival;

  /// No description provided for @staysReception.
  ///
  /// In en, this message translates to:
  /// **'Reception contact'**
  String get staysReception;

  /// No description provided for @staysDoorCode.
  ///
  /// In en, this message translates to:
  /// **'Door code'**
  String get staysDoorCode;

  /// No description provided for @staysWifiName.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi name'**
  String get staysWifiName;

  /// No description provided for @staysWifiPassword.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi password'**
  String get staysWifiPassword;

  /// No description provided for @staysAccessNotes.
  ///
  /// In en, this message translates to:
  /// **'Access instructions'**
  String get staysAccessNotes;

  /// No description provided for @staysCityTax.
  ///
  /// In en, this message translates to:
  /// **'City tax per person per night'**
  String get staysCityTax;

  /// No description provided for @staysCityTaxPersons.
  ///
  /// In en, this message translates to:
  /// **'People paying the tax'**
  String get staysCityTaxPersons;

  /// No description provided for @staysCityTaxPersonsHint.
  ///
  /// In en, this message translates to:
  /// **'When empty, the guests of the stay are used.'**
  String get staysCityTaxPersonsHint;

  /// No description provided for @staysLateArrivalValue.
  ///
  /// In en, this message translates to:
  /// **'Arrival at {time}'**
  String staysLateArrivalValue(String time);

  /// No description provided for @staysReceptionValue.
  ///
  /// In en, this message translates to:
  /// **'Reception: {contact}'**
  String staysReceptionValue(String contact);

  /// No description provided for @staysDoorCodeValue.
  ///
  /// In en, this message translates to:
  /// **'Door code: {code}'**
  String staysDoorCodeValue(String code);

  /// No description provided for @staysWifiValue.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi: {value}'**
  String staysWifiValue(String value);

  /// No description provided for @staysCityTaxEach.
  ///
  /// In en, this message translates to:
  /// **'City tax: {amount} per person per night'**
  String staysCityTaxEach(String amount);

  /// No description provided for @staysCityTaxValue.
  ///
  /// In en, this message translates to:
  /// **'City tax: {total} ({amount} × {nights} nights × {persons} people)'**
  String staysCityTaxValue(String total, String amount, int nights, int persons);

  /// No description provided for @staysSectionCost.
  ///
  /// In en, this message translates to:
  /// **'Cost and cancellation'**
  String get staysSectionCost;

  /// No description provided for @staysCost.
  ///
  /// In en, this message translates to:
  /// **'Expected cost'**
  String get staysCost;

  /// No description provided for @staysCostCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get staysCostCurrency;

  /// No description provided for @staysCostHint.
  ///
  /// In en, this message translates to:
  /// **'Optional: it will be the starting amount of “Create expense”.'**
  String get staysCostHint;

  /// No description provided for @staysFreeCancellation.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation until'**
  String get staysFreeCancellation;

  /// No description provided for @staysFreeCancellationNone.
  ///
  /// In en, this message translates to:
  /// **'no date'**
  String get staysFreeCancellationNone;

  /// No description provided for @staysFreeCancellationClear.
  ///
  /// In en, this message translates to:
  /// **'Remove the date'**
  String get staysFreeCancellationClear;

  /// No description provided for @staysSectionServices.
  ///
  /// In en, this message translates to:
  /// **'Services and directions'**
  String get staysSectionServices;

  /// No description provided for @staysAmenityBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get staysAmenityBreakfast;

  /// No description provided for @staysAmenityParking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get staysAmenityParking;

  /// No description provided for @staysAmenityWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get staysAmenityWifi;

  /// No description provided for @staysAmenityKitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get staysAmenityKitchen;

  /// No description provided for @staysDirections.
  ///
  /// In en, this message translates to:
  /// **'How to get there'**
  String get staysDirections;

  /// No description provided for @staysCancellationUntil.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation until {date}'**
  String staysCancellationUntil(String date);

  /// No description provided for @staysCancellationSoon.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Free cancellation: last day today} =1{Free cancellation: 1 day left ({date})} other{Free cancellation: {count} days left ({date})}}'**
  String staysCancellationSoon(int count, String date);

  /// No description provided for @staysCancellationExpired.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation ended on {date}'**
  String staysCancellationExpired(String date);

  /// No description provided for @staysCostEstimated.
  ///
  /// In en, this message translates to:
  /// **'Expected cost: {amount}'**
  String staysCostEstimated(String amount);

  /// No description provided for @staysAmenities.
  ///
  /// In en, this message translates to:
  /// **'Included: {list}'**
  String staysAmenities(String list);

  /// No description provided for @staysGapsWarning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night of the trip without a stay: {nights}.} other{{count} nights of the trip without a stay: {nights}.}}'**
  String staysGapsWarning(int count, String nights);

  /// No description provided for @staysGapsHint.
  ///
  /// In en, this message translates to:
  /// **'Just a reminder: if it is on purpose, you can ignore it.'**
  String get staysGapsHint;

  /// No description provided for @sectionsViewCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get sectionsViewCards;

  /// No description provided for @sectionsViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get sectionsViewList;

  /// No description provided for @sectionsViewDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get sectionsViewDetails;

  /// No description provided for @sectionsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get sectionsEdit;

  /// No description provided for @sectionsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get sectionsDelete;

  /// No description provided for @sectionsMore.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get sectionsMore;

  /// No description provided for @sectionsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sectionsCancel;

  /// No description provided for @sectionsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get sectionsSave;

  /// No description provided for @sectionsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get sectionsSaved;

  /// No description provided for @sectionsSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check the connection and try again.'**
  String get sectionsSaveError;

  /// No description provided for @sectionsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the data. Try again later.'**
  String get sectionsLoadError;

  /// No description provided for @sectionsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete for everyone?'**
  String get sectionsDeleteTitle;

  /// No description provided for @sectionsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'“{name}” will be deleted for every traveler. This cannot be undone.'**
  String sectionsDeleteBody(String name);

  /// No description provided for @sectionsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get sectionsDeleted;

  /// No description provided for @sectionsDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete: only its creator or the trip owner can delete it.'**
  String get sectionsDeleteError;

  /// No description provided for @sectionsOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get sectionsOpenMap;

  /// No description provided for @sectionsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get sectionsOpen;

  /// No description provided for @sectionsOpenMapShort.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get sectionsOpenMapShort;

  /// No description provided for @sectionsInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get sectionsInfo;

  /// No description provided for @sectionsAddDetails.
  ///
  /// In en, this message translates to:
  /// **'Add details'**
  String get sectionsAddDetails;

  /// No description provided for @sectionsStepBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get sectionsStepBack;

  /// No description provided for @sectionsStepNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sectionsStepNext;

  /// No description provided for @sectionsStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String sectionsStepOf(int step, int total);

  /// No description provided for @sectionsAddChoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you want to add it?'**
  String get sectionsAddChoiceTitle;

  /// No description provided for @sectionsAddSearchMaps.
  ///
  /// In en, this message translates to:
  /// **'Search Google Maps'**
  String get sectionsAddSearchMaps;

  /// No description provided for @sectionsAddSearchMapsHint.
  ///
  /// In en, this message translates to:
  /// **'Find the place and the address and position fill in by themselves'**
  String get sectionsAddSearchMapsHint;

  /// No description provided for @sectionsAddManual.
  ///
  /// In en, this message translates to:
  /// **'Enter manually'**
  String get sectionsAddManual;

  /// No description provided for @sectionsAddManualHint.
  ///
  /// In en, this message translates to:
  /// **'Write the name, address and details yourself'**
  String get sectionsAddManualHint;

  /// No description provided for @sectionsAddChoiceHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how to start: you can change everything later.'**
  String get sectionsAddChoiceHint;

  /// No description provided for @sectionsAddPasteLink.
  ///
  /// In en, this message translates to:
  /// **'Paste a link'**
  String get sectionsAddPasteLink;

  /// No description provided for @sectionsAddPasteLinkHint.
  ///
  /// In en, this message translates to:
  /// **'From Google Maps or the place\'s website'**
  String get sectionsAddPasteLinkHint;

  /// No description provided for @sectionsAddPasteLinkField.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get sectionsAddPasteLinkField;

  /// No description provided for @sectionsAddPasteLinkGo.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get sectionsAddPasteLinkGo;

  /// No description provided for @sectionsAddPasteLinkUnknown.
  ///
  /// In en, this message translates to:
  /// **'I can\'t find the name in the link: type it in the search.'**
  String get sectionsAddPasteLinkUnknown;

  /// No description provided for @sectionsSummaryRestaurants.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 restaurant} other{{count} restaurants}} · {other} booked'**
  String sectionsSummaryRestaurants(int count, int other);

  /// No description provided for @sectionsSummaryTransport.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 leg} other{{count} legs}} · {other} booked'**
  String sectionsSummaryTransport(int count, int other);

  /// No description provided for @sectionsSummaryBookings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking} other{{count} bookings}}'**
  String sectionsSummaryBookings(int count);

  /// No description provided for @sectionsSummaryExpiring.
  ///
  /// In en, this message translates to:
  /// **'{count} due soon'**
  String sectionsSummaryExpiring(int count);

  /// No description provided for @sectionsSummaryPlaces.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved place} other{{count} saved places}}'**
  String sectionsSummaryPlaces(int count);

  /// No description provided for @sectionsSummaryChecklists.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 list} other{{count} lists}} · before and after the trip'**
  String sectionsSummaryChecklists(int count);

  /// No description provided for @sectionsSummaryNotes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 group note} other{{count} group notes}}'**
  String sectionsSummaryNotes(int count);

  /// No description provided for @sectionsSummaryMemories.
  ///
  /// In en, this message translates to:
  /// **'Group diary · {count, plural, =1{1 day written} other{{count} days written}}'**
  String sectionsSummaryMemories(int count);

  /// No description provided for @sectionsSummaryShopping.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 thing} other{{count} things}} · {other} bought'**
  String sectionsSummaryShopping(int count, int other);

  /// No description provided for @sectionsSummaryStays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stay} other{{count} stays}} · {other, plural, =1{1 night covered} other{{other} nights covered}}'**
  String sectionsSummaryStays(int count, int other);

  /// No description provided for @sectionsStaysAllCovered.
  ///
  /// In en, this message translates to:
  /// **'All {count} nights have a place to stay'**
  String sectionsStaysAllCovered(int count);

  /// No description provided for @placesAllIntro.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The only place of the trip, from every section} other{All {count} places of the trip, from every section}}'**
  String placesAllIntro(int count);

  /// No description provided for @placesAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get placesAll;

  /// No description provided for @placesOther.
  ///
  /// In en, this message translates to:
  /// **'Other places'**
  String get placesOther;

  /// No description provided for @placesNoZone.
  ///
  /// In en, this message translates to:
  /// **'No area'**
  String get placesNoZone;

  /// No description provided for @placesOnce.
  ///
  /// In en, this message translates to:
  /// **'Each place appears once, even if it is in more sections. Tap it to open it where it is saved.'**
  String get placesOnce;

  /// No description provided for @placesViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get placesViewList;

  /// No description provided for @placesViewMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get placesViewMap;

  /// No description provided for @sectionsSummaryBucket.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 idea} other{{count} ideas}} · {members, plural, =1{1 traveller} other{{members} travellers}} · {toVote} to vote'**
  String sectionsSummaryBucket(int count, int members, int toVote);

  /// No description provided for @stripPrevious.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get stripPrevious;

  /// No description provided for @stripNext.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get stripNext;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingNoName.
  ///
  /// In en, this message translates to:
  /// **'Hi!'**
  String get homeGreetingNoName;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up your trips from here.'**
  String get homeSubtitle;

  /// No description provided for @homeNowTrip.
  ///
  /// In en, this message translates to:
  /// **'On the road now'**
  String get homeNowTrip;

  /// No description provided for @homeNextTrip.
  ///
  /// In en, this message translates to:
  /// **'Your next trip'**
  String get homeNextTrip;

  /// No description provided for @homeCountdown.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Starts today} =1{Starts tomorrow} other{Starts in {count} days}}'**
  String homeCountdown(int count);

  /// No description provided for @homeOtherTrips.
  ///
  /// In en, this message translates to:
  /// **'Other trips'**
  String get homeOtherTrips;

  /// No description provided for @homeNoTrips.
  ///
  /// In en, this message translates to:
  /// **'You have no trips planned yet: create one to start.'**
  String get homeNoTrips;

  /// No description provided for @homeAllTrips.
  ///
  /// In en, this message translates to:
  /// **'All my trips'**
  String get homeAllTrips;

  /// No description provided for @homeGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGoodMorning;

  /// No description provided for @homeGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGoodAfternoon;

  /// No description provided for @homeGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGoodEvening;

  /// No description provided for @homeNextTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Next trip'**
  String get homeNextTripTitle;

  /// No description provided for @homeBeforeDeparture.
  ///
  /// In en, this message translates to:
  /// **'Before departure'**
  String get homeBeforeDeparture;

  /// No description provided for @homeDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day to departure} other{days to departure}}'**
  String homeDaysToGo(int count);

  /// No description provided for @homeOtherTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'Other trips'**
  String get homeOtherTripsTitle;

  /// No description provided for @homeOtherTripsNone.
  ///
  /// In en, this message translates to:
  /// **'No other trips for now. New and finished trips will appear here.'**
  String get homeOtherTripsNone;

  /// No description provided for @homeMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'What is missing'**
  String get homeMissingTitle;

  /// No description provided for @homeOtherTripsHikari.
  ///
  /// In en, this message translates to:
  /// **'For now there is only this trip. When you create another one, you will find it here.'**
  String get homeOtherTripsHikari;

  /// No description provided for @homeTripsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the trips. Try again later.'**
  String get homeTripsError;

  /// No description provided for @tripHomeBefore.
  ///
  /// In en, this message translates to:
  /// **'Before the trip'**
  String get tripHomeBefore;

  /// No description provided for @tripHomeDuring.
  ///
  /// In en, this message translates to:
  /// **'During the trip'**
  String get tripHomeDuring;

  /// No description provided for @tripHomeAfter.
  ///
  /// In en, this message translates to:
  /// **'After the trip'**
  String get tripHomeAfter;

  /// No description provided for @tripHomeCountdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get tripHomeCountdownTitle;

  /// No description provided for @tripHomeDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{We leave today} =1{1 day to go} other{{count} days to go}}'**
  String tripHomeDaysLeft(int count);

  /// No description provided for @tripHomeDuringTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tripHomeDuringTitle;

  /// No description provided for @tripHomeAfterTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip over'**
  String get tripHomeAfterTitle;

  /// No description provided for @tripHomeEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended on {day}'**
  String tripHomeEnded(String day);

  /// No description provided for @tripHomeReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you ready?'**
  String get tripHomeReadyTitle;

  /// No description provided for @tripCloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Close the trip'**
  String get tripCloseTitle;

  /// No description provided for @tripCloseBackSince.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{back today} =1{back for 1 day} other{back for {days} days}}'**
  String tripCloseBackSince(int days);

  /// No description provided for @tripCloseHikari.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Four things and the trip is archived properly.'**
  String get tripCloseHikari;

  /// No description provided for @tripCloseAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts settled'**
  String get tripCloseAccounts;

  /// No description provided for @tripCloseAccountsHint.
  ///
  /// In en, this message translates to:
  /// **'Check that nobody owes anything'**
  String get tripCloseAccountsHint;

  /// No description provided for @tripCloseRate.
  ///
  /// In en, this message translates to:
  /// **'Rate the places'**
  String get tripCloseRate;

  /// No description provided for @tripCloseRateHint.
  ///
  /// In en, this message translates to:
  /// **'Restaurants tried and places visited'**
  String get tripCloseRateHint;

  /// No description provided for @tripCloseFolder.
  ///
  /// In en, this message translates to:
  /// **'Memories folder'**
  String get tripCloseFolder;

  /// No description provided for @tripCloseFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Add the link to the shared photos'**
  String get tripCloseFolderHint;

  /// No description provided for @tripCloseReport.
  ///
  /// In en, this message translates to:
  /// **'Export the report'**
  String get tripCloseReport;

  /// No description provided for @tripCloseReportHint.
  ///
  /// In en, this message translates to:
  /// **'PDF of the whole trip, to keep'**
  String get tripCloseReportHint;

  /// No description provided for @tripCloseFooter.
  ///
  /// In en, this message translates to:
  /// **'When you are done the trip moves to \"Archive\" (always available).'**
  String get tripCloseFooter;

  /// No description provided for @tripCloseArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive the trip'**
  String get tripCloseArchive;

  /// No description provided for @tripCloseOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Four steps to archive it'**
  String get tripCloseOpenHint;

  /// No description provided for @tripHomeDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get tripHomeDirections;

  /// No description provided for @tripHomeAtHome.
  ///
  /// In en, this message translates to:
  /// **'At home {time}'**
  String tripHomeAtHome(String time);

  /// No description provided for @tripHomeConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get tripHomeConvert;

  /// No description provided for @tripHomeEmergencies.
  ///
  /// In en, this message translates to:
  /// **'Emergencies'**
  String get tripHomeEmergencies;

  /// No description provided for @tripHomeReadiness.
  ///
  /// In en, this message translates to:
  /// **'Readiness'**
  String get tripHomeReadiness;

  /// No description provided for @tripHomeReadyOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String tripHomeReadyOf(int done, int total);

  /// No description provided for @tripHomePreparing.
  ///
  /// In en, this message translates to:
  /// **'Getting ready'**
  String get tripHomePreparing;

  /// No description provided for @tripHomePhaseByDates.
  ///
  /// In en, this message translates to:
  /// **'the phase changes by itself with the dates'**
  String get tripHomePhaseByDates;

  /// No description provided for @tripHomeDaysLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day left} other{days left}}'**
  String tripHomeDaysLeftLabel(int count);

  /// No description provided for @tripHomeBucketIdeas.
  ///
  /// In en, this message translates to:
  /// **'bucket ideas'**
  String get tripHomeBucketIdeas;

  /// No description provided for @tripHomeReadyPercent.
  ///
  /// In en, this message translates to:
  /// **'readiness'**
  String get tripHomeReadyPercent;

  /// No description provided for @tripHomeReadyStays.
  ///
  /// In en, this message translates to:
  /// **'A stay for every night'**
  String get tripHomeReadyStays;

  /// No description provided for @tripHomeReadyStaysMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night without a stay} other{{count} nights without a stay}}'**
  String tripHomeReadyStaysMissing(int count);

  /// No description provided for @tripHomeReadyOutbound.
  ///
  /// In en, this message translates to:
  /// **'Outbound transport'**
  String get tripHomeReadyOutbound;

  /// No description provided for @tripHomeReadyReturn.
  ///
  /// In en, this message translates to:
  /// **'Return transport'**
  String get tripHomeReadyReturn;

  /// No description provided for @tripHomeReadyPacking.
  ///
  /// In en, this message translates to:
  /// **'Packing done'**
  String get tripHomeReadyPacking;

  /// No description provided for @tripHomeReadyBudget.
  ///
  /// In en, this message translates to:
  /// **'Personal budget set'**
  String get tripHomeReadyBudget;

  /// No description provided for @tripHomeDeadlinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Next deadlines'**
  String get tripHomeDeadlinesTitle;

  /// No description provided for @tripHomeBookBy.
  ///
  /// In en, this message translates to:
  /// **'{day} · book by: {name}'**
  String tripHomeBookBy(String day, String name);

  /// No description provided for @tripHomeFreeCancel.
  ///
  /// In en, this message translates to:
  /// **'{day} · free cancellation: {name}'**
  String tripHomeFreeCancel(String day, String name);

  /// No description provided for @tripHomeCheckIn.
  ///
  /// In en, this message translates to:
  /// **'{day} · online check-in opens: {name}'**
  String tripHomeCheckIn(String day, String name);

  /// No description provided for @tripHomePackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Packing'**
  String get tripHomePackingTitle;

  /// No description provided for @tripHomeTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tripHomeTodayTitle;

  /// No description provided for @tripHomeTodayEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned for today.'**
  String get tripHomeTodayEmpty;

  /// No description provided for @tripHomeTodayCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in: {name}'**
  String tripHomeTodayCheckIn(String name);

  /// No description provided for @tripHomeTodayCheckOut.
  ///
  /// In en, this message translates to:
  /// **'Check-out: {name}'**
  String tripHomeTodayCheckOut(String name);

  /// No description provided for @tripHomeNext.
  ///
  /// In en, this message translates to:
  /// **'Next at {time}: {name}'**
  String tripHomeNext(String time, String name);

  /// No description provided for @tripHomePlaceTitle.
  ///
  /// In en, this message translates to:
  /// **'On site'**
  String get tripHomePlaceTitle;

  /// No description provided for @tripHomeLocalTime.
  ///
  /// In en, this message translates to:
  /// **'Local time {time} ({zone})'**
  String tripHomeLocalTime(String time, String zone);

  /// No description provided for @tripHomeQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get tripHomeQuickTitle;

  /// No description provided for @tripHomeAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get tripHomeAddExpense;

  /// No description provided for @tripHomeAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get tripHomeAddNote;

  /// No description provided for @tripHomeWeatherToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s weather'**
  String get tripHomeWeatherToday;

  /// No description provided for @tripHomeWeatherStart.
  ///
  /// In en, this message translates to:
  /// **'Weather on departure ({day})'**
  String tripHomeWeatherStart(String day);

  /// No description provided for @tripHomeSpentTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get tripHomeSpentTitle;

  /// No description provided for @tripHomeSpentSoFar.
  ///
  /// In en, this message translates to:
  /// **'So far: {amount}'**
  String tripHomeSpentSoFar(String amount);

  /// No description provided for @tripHomeSpentToday.
  ///
  /// In en, this message translates to:
  /// **'Today: {amount}'**
  String tripHomeSpentToday(String amount);

  /// No description provided for @tripHomeDebtsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open debts'**
  String get tripHomeDebtsTitle;

  /// No description provided for @tripHomeDebtsAfter.
  ///
  /// In en, this message translates to:
  /// **'Bills to settle'**
  String get tripHomeDebtsAfter;

  /// No description provided for @tripHomeDebtsNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to settle.'**
  String get tripHomeDebtsNone;

  /// No description provided for @tripHomeYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {name}'**
  String tripHomeYouOwe(String name);

  /// No description provided for @tripHomeOwesYou.
  ///
  /// In en, this message translates to:
  /// **'{name} owes you'**
  String tripHomeOwesYou(String name);

  /// No description provided for @bucketLinkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link. You can copy it and open it in your browser.'**
  String get bucketLinkOpenFailed;

  /// No description provided for @bucketDeleteRequestBody.
  ///
  /// In en, this message translates to:
  /// **'You are about to request deletion of this idea. It will not be deleted immediately: the Organiser must review the request.'**
  String get bucketDeleteRequestBody;

  /// No description provided for @bucketFindPlaceHint.
  ///
  /// In en, this message translates to:
  /// **'Find a place on Google Maps or enter details manually.'**
  String get bucketFindPlaceHint;

  /// No description provided for @bucketCheckFields.
  ///
  /// In en, this message translates to:
  /// **'Check required fields, duration and links (up to 20 valid URLs).'**
  String get bucketCheckFields;

  /// No description provided for @bucketNoDuplicateCreated.
  ///
  /// In en, this message translates to:
  /// **'No second idea was created. You can change the name or select another place.'**
  String get bucketNoDuplicateCreated;

  /// No description provided for @bucketProposedDeletions.
  ///
  /// In en, this message translates to:
  /// **'Ideas proposed for deletion: {count}'**
  String bucketProposedDeletions(int count);

  /// No description provided for @bucketDeleteForever.
  ///
  /// In en, this message translates to:
  /// **'The idea \"{name}\" and its votes will be permanently deleted.'**
  String bucketDeleteForever(String name);

  /// No description provided for @bucketTotalLoaded.
  ///
  /// In en, this message translates to:
  /// **'{loaded} of {total} ideas shown'**
  String bucketTotalLoaded(int total, int loaded);

  /// No description provided for @bucketLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Load failed. Please retry.'**
  String get bucketLoadFailed;

  /// No description provided for @bucketCouldNotOpenGoogle.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Maps.'**
  String get bucketCouldNotOpenGoogle;

  /// No description provided for @bucketEditActivity.
  ///
  /// In en, this message translates to:
  /// **'Edit idea'**
  String get bucketEditActivity;

  /// No description provided for @bucketGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get bucketGroup;

  /// No description provided for @bucketVotes.
  ///
  /// In en, this message translates to:
  /// **'votes'**
  String get bucketVotes;

  /// No description provided for @bucketVotedOf.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} voted'**
  String bucketVotedOf(int count, int total);

  /// No description provided for @bucketAllVoted.
  ///
  /// In en, this message translates to:
  /// **'Everyone voted'**
  String get bucketAllVoted;

  /// No description provided for @bucketMissingVotes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 vote missing} other{{count} votes missing}}'**
  String bucketMissingVotes(int count);

  /// No description provided for @bucketOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get bucketOpenLink;

  /// No description provided for @bucketTheLinkIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'The link is invalid.'**
  String get bucketTheLinkIsInvalid;

  /// No description provided for @bucketCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get bucketCopyLink;

  /// No description provided for @bucketYourPriority.
  ///
  /// In en, this message translates to:
  /// **'Your priority'**
  String get bucketYourPriority;

  /// No description provided for @bucketNoVotes.
  ///
  /// In en, this message translates to:
  /// **'No votes'**
  String get bucketNoVotes;

  /// No description provided for @bucketAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get bucketAverage;

  /// No description provided for @bucketEveryoneHasVoted.
  ///
  /// In en, this message translates to:
  /// **'Everyone has voted'**
  String get bucketEveryoneHasVoted;

  /// No description provided for @bucketWaitingForOtherTravelers.
  ///
  /// In en, this message translates to:
  /// **'Waiting for other travelers'**
  String get bucketWaitingForOtherTravelers;

  /// No description provided for @bucketAddToItinerary.
  ///
  /// In en, this message translates to:
  /// **'Add to itinerary'**
  String get bucketAddToItinerary;

  /// No description provided for @bucketRequestDeletion.
  ///
  /// In en, this message translates to:
  /// **'Request deletion?'**
  String get bucketRequestDeletion;

  /// No description provided for @bucketCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get bucketCancel;

  /// No description provided for @bucketContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get bucketContinue;

  /// No description provided for @bucketConfirmTheRequest.
  ///
  /// In en, this message translates to:
  /// **'Confirm the request'**
  String get bucketConfirmTheRequest;

  /// No description provided for @bucketTypeDeleteToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm.'**
  String get bucketTypeDeleteToConfirm;

  /// No description provided for @bucketDelete.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get bucketDelete;

  /// No description provided for @bucketSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get bucketSendRequest;

  /// No description provided for @bucketRequestSentTheActivity.
  ///
  /// In en, this message translates to:
  /// **'Request sent. The idea remains visible pending review.'**
  String get bucketRequestSentTheActivity;

  /// No description provided for @bucketRequestFailedOrAlready.
  ///
  /// In en, this message translates to:
  /// **'Request failed or already exists. Check your permissions.'**
  String get bucketRequestFailedOrAlready;

  /// No description provided for @bucketUnableToSaveThe.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the idea. Please try again.'**
  String get bucketUnableToSaveThe;

  /// No description provided for @bucketThisActivityAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This idea is already in the Bucket list.'**
  String get bucketThisActivityAlreadyExists;

  /// No description provided for @bucketSignInToSave.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save the idea.'**
  String get bucketSignInToSave;

  /// No description provided for @bucketYouDoNotHave.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to create this idea.'**
  String get bucketYouDoNotHave;

  /// No description provided for @bucketThisActivityNoLonger.
  ///
  /// In en, this message translates to:
  /// **'This idea no longer exists. Refresh the Bucket list.'**
  String get bucketThisActivityNoLonger;

  /// No description provided for @bucketTheActivityWasChanged.
  ///
  /// In en, this message translates to:
  /// **'The idea was changed elsewhere. Refresh the Bucket list.'**
  String get bucketTheActivityWasChanged;

  /// No description provided for @bucketSomeProtectedActivityInformation.
  ///
  /// In en, this message translates to:
  /// **'Some protected information of the idea cannot be changed.'**
  String get bucketSomeProtectedActivityInformation;

  /// No description provided for @bucketSearchUnavailablePleaseRetry.
  ///
  /// In en, this message translates to:
  /// **'Search unavailable. Please retry.'**
  String get bucketSearchUnavailablePleaseRetry;

  /// No description provided for @bucketUnableToLoadThis.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this place.'**
  String get bucketUnableToLoadThis;

  /// No description provided for @bucketNewActivity.
  ///
  /// In en, this message translates to:
  /// **'New idea'**
  String get bucketNewActivity;

  /// No description provided for @bucketAddV2.
  ///
  /// In en, this message translates to:
  /// **'Add idea'**
  String get bucketAddV2;

  /// No description provided for @bucketEmptyV2.
  ///
  /// In en, this message translates to:
  /// **'No ideas yet. Add the first thing you would like to do.'**
  String get bucketEmptyV2;

  /// No description provided for @bucketMyVoteV2.
  ///
  /// In en, this message translates to:
  /// **'My vote'**
  String get bucketMyVoteV2;

  /// No description provided for @bucketGroupPriorityV2.
  ///
  /// In en, this message translates to:
  /// **'Group priority'**
  String get bucketGroupPriorityV2;

  /// No description provided for @bucketPanelMyVote.
  ///
  /// In en, this message translates to:
  /// **'Your vote: {level}'**
  String bucketPanelMyVote(String level);

  /// No description provided for @bucketPanelGroup.
  ///
  /// In en, this message translates to:
  /// **'Group priority: {level}'**
  String bucketPanelGroup(String level);

  /// No description provided for @sectionsSummaryBucketV2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 idea} other{{count} ideas}} · {members, plural, =1{1 traveller} other{{members} travellers}} · {toVote} for you to vote'**
  String sectionsSummaryBucketV2(int count, int members, int toVote);

  /// No description provided for @bucketFindAPlace.
  ///
  /// In en, this message translates to:
  /// **'Find a place'**
  String get bucketFindAPlace;

  /// No description provided for @bucketSearchPlaces.
  ///
  /// In en, this message translates to:
  /// **'Search places'**
  String get bucketSearchPlaces;

  /// No description provided for @bucketSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get bucketSearch;

  /// No description provided for @bucketGoogleMapsPlaceLinked.
  ///
  /// In en, this message translates to:
  /// **'Google Maps place linked'**
  String get bucketGoogleMapsPlaceLinked;

  /// No description provided for @bucketRemovePlace.
  ///
  /// In en, this message translates to:
  /// **'Remove place'**
  String get bucketRemovePlace;

  /// No description provided for @bucketOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Open map'**
  String get bucketOpenMap;

  /// No description provided for @bucketActivityDetails.
  ///
  /// In en, this message translates to:
  /// **'Idea details'**
  String get bucketActivityDetails;

  /// No description provided for @bucketActivityName.
  ///
  /// In en, this message translates to:
  /// **'Idea name *'**
  String get bucketActivityName;

  /// No description provided for @bucketCityArea.
  ///
  /// In en, this message translates to:
  /// **'City / area *'**
  String get bucketCityArea;

  /// No description provided for @bucketCountry.
  ///
  /// In en, this message translates to:
  /// **'Country *'**
  String get bucketCountry;

  /// No description provided for @bucketCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get bucketCategory;

  /// No description provided for @bucketCustomCategoryOptional.
  ///
  /// In en, this message translates to:
  /// **'Custom category (optional)'**
  String get bucketCustomCategoryOptional;

  /// No description provided for @bucketDurationInMinutesOptional.
  ///
  /// In en, this message translates to:
  /// **'Duration in minutes (optional)'**
  String get bucketDurationInMinutesOptional;

  /// No description provided for @bucketUsefulLinks.
  ///
  /// In en, this message translates to:
  /// **'Useful links'**
  String get bucketUsefulLinks;

  /// No description provided for @bucketLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get bucketLink;

  /// No description provided for @bucketRemoveLink.
  ///
  /// In en, this message translates to:
  /// **'Remove link'**
  String get bucketRemoveLink;

  /// No description provided for @bucketAddALink.
  ///
  /// In en, this message translates to:
  /// **'Add a link'**
  String get bucketAddALink;

  /// No description provided for @bucketNotesAndInformation.
  ///
  /// In en, this message translates to:
  /// **'Notes and information'**
  String get bucketNotesAndInformation;

  /// No description provided for @bucketNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get bucketNotes;

  /// No description provided for @bucketDelete2.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get bucketDelete2;

  /// No description provided for @bucketActivityAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Idea already exists'**
  String get bucketActivityAlreadyExists;

  /// No description provided for @bucketContinueEditing.
  ///
  /// In en, this message translates to:
  /// **'Continue editing'**
  String get bucketContinueEditing;

  /// No description provided for @bucketOpenExistingActivity.
  ///
  /// In en, this message translates to:
  /// **'Open the existing idea'**
  String get bucketOpenExistingActivity;

  /// No description provided for @bucketSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get bucketSaving;

  /// No description provided for @bucketSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get bucketSave;

  /// No description provided for @bucketAttraction.
  ///
  /// In en, this message translates to:
  /// **'Attraction'**
  String get bucketAttraction;

  /// No description provided for @bucketArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get bucketArea;

  /// No description provided for @bucketCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get bucketCity;

  /// No description provided for @bucketExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get bucketExperience;

  /// No description provided for @bucketEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get bucketEvent;

  /// No description provided for @bucketOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get bucketOther;

  /// No description provided for @bucketRequestsToReview.
  ///
  /// In en, this message translates to:
  /// **'Requests to review'**
  String get bucketRequestsToReview;

  /// No description provided for @bucketDeletionRequests.
  ///
  /// In en, this message translates to:
  /// **'Deletion requests'**
  String get bucketDeletionRequests;

  /// No description provided for @bucketNoReasonProvided.
  ///
  /// In en, this message translates to:
  /// **'No reason provided'**
  String get bucketNoReasonProvided;

  /// No description provided for @bucketReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get bucketReject;

  /// No description provided for @bucketApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get bucketApprove;

  /// No description provided for @bucketDeletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently?'**
  String get bucketDeletePermanently;

  /// No description provided for @bucketRejectTheRequest.
  ///
  /// In en, this message translates to:
  /// **'Reject the request?'**
  String get bucketRejectTheRequest;

  /// No description provided for @bucketTheActivityWillRemain.
  ///
  /// In en, this message translates to:
  /// **'The idea will remain in the Bucket list.'**
  String get bucketTheActivityWillRemain;

  /// No description provided for @bucketDeletePermanently2.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get bucketDeletePermanently2;

  /// No description provided for @bucketConfirmRejection.
  ///
  /// In en, this message translates to:
  /// **'Confirm rejection'**
  String get bucketConfirmRejection;

  /// No description provided for @bucketActivityDeleted.
  ///
  /// In en, this message translates to:
  /// **'Idea deleted.'**
  String get bucketActivityDeleted;

  /// No description provided for @bucketRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected.'**
  String get bucketRequestRejected;

  /// No description provided for @bucketOperationNotCompletedRefresh.
  ///
  /// In en, this message translates to:
  /// **'Operation not completed. Refresh and retry.'**
  String get bucketOperationNotCompletedRefresh;

  /// No description provided for @bucketEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get bucketEdit;

  /// No description provided for @bucketSearchActivityCityCategory.
  ///
  /// In en, this message translates to:
  /// **'Search idea, city, category...'**
  String get bucketSearchActivityCityCategory;

  /// No description provided for @bucketLoadingActivities.
  ///
  /// In en, this message translates to:
  /// **'Loading ideas...'**
  String get bucketLoadingActivities;

  /// No description provided for @bucketAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get bucketAll;

  /// No description provided for @bucketPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get bucketPriority;

  /// No description provided for @bucketVotes2.
  ///
  /// In en, this message translates to:
  /// **'Votes'**
  String get bucketVotes2;

  /// No description provided for @bucketComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get bucketComplete;

  /// No description provided for @bucketPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get bucketPending;

  /// No description provided for @bucketMyVote.
  ///
  /// In en, this message translates to:
  /// **'My vote'**
  String get bucketMyVote;

  /// No description provided for @bucketVoted.
  ///
  /// In en, this message translates to:
  /// **'Voted'**
  String get bucketVoted;

  /// No description provided for @bucketToVote.
  ///
  /// In en, this message translates to:
  /// **'To vote'**
  String get bucketToVote;

  /// No description provided for @bucketSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get bucketSort;

  /// No description provided for @bucketGroupPriority.
  ///
  /// In en, this message translates to:
  /// **'Group priority'**
  String get bucketGroupPriority;

  /// No description provided for @bucketAverageVote.
  ///
  /// In en, this message translates to:
  /// **'Average vote'**
  String get bucketAverageVote;

  /// No description provided for @bucketVoters.
  ///
  /// In en, this message translates to:
  /// **'Voters'**
  String get bucketVoters;

  /// No description provided for @bucketName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get bucketName;

  /// No description provided for @bucketCreationDate.
  ///
  /// In en, this message translates to:
  /// **'Creation date'**
  String get bucketCreationDate;

  /// No description provided for @bucketSortDirection.
  ///
  /// In en, this message translates to:
  /// **'Sort direction'**
  String get bucketSortDirection;

  /// No description provided for @bucketAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending ↑'**
  String get bucketAscending;

  /// No description provided for @bucketDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending ↓'**
  String get bucketDescending;

  /// No description provided for @bucketResetFiltersAndSorting.
  ///
  /// In en, this message translates to:
  /// **'Reset filters and sorting'**
  String get bucketResetFiltersAndSorting;

  /// No description provided for @bucketRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get bucketRefresh;

  /// No description provided for @bucketFiltersAndSorting.
  ///
  /// In en, this message translates to:
  /// **'Filters and sorting'**
  String get bucketFiltersAndSorting;

  /// No description provided for @bucketCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get bucketCards;

  /// No description provided for @bucketList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get bucketList;

  /// No description provided for @bucketDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get bucketDetails;

  /// No description provided for @bucketCountingActivities.
  ///
  /// In en, this message translates to:
  /// **'Counting ideas…'**
  String get bucketCountingActivities;

  /// No description provided for @bucketFiltersApplyToLoaded.
  ///
  /// In en, this message translates to:
  /// **'Filters apply to the ideas already shown: scroll to see more.'**
  String get bucketFiltersApplyToLoaded;

  /// No description provided for @bucketNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results.'**
  String get bucketNoResults;

  /// No description provided for @bucketLoadMoreActivities.
  ///
  /// In en, this message translates to:
  /// **'Load more ideas'**
  String get bucketLoadMoreActivities;

  /// No description provided for @bucketThisGoogleMapsPlace.
  ///
  /// In en, this message translates to:
  /// **'This Google Maps place is already in the Bucket List.'**
  String get bucketThisGoogleMapsPlace;

  /// No description provided for @bucketAnActivityWithThe.
  ///
  /// In en, this message translates to:
  /// **'An idea with the same name and city already exists.'**
  String get bucketAnActivityWithThe;

  /// No description provided for @bucketVoteNotSavedPlease.
  ///
  /// In en, this message translates to:
  /// **'Vote not saved. Please retry.'**
  String get bucketVoteNotSavedPlease;

  /// No description provided for @sectionsContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get sectionsContact;

  /// No description provided for @sectionsContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact {name}'**
  String sectionsContactTitle(String name);

  /// No description provided for @sectionsExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get sectionsExpense;

  /// No description provided for @sectionsExpenseCreate.
  ///
  /// In en, this message translates to:
  /// **'Create expense'**
  String get sectionsExpenseCreate;

  /// No description provided for @sectionsExpenseLinkExisting.
  ///
  /// In en, this message translates to:
  /// **'Link existing expense'**
  String get sectionsExpenseLinkExisting;

  /// No description provided for @sectionsExpenseView.
  ///
  /// In en, this message translates to:
  /// **'View expense'**
  String get sectionsExpenseView;

  /// No description provided for @sectionsExpenseLinked.
  ///
  /// In en, this message translates to:
  /// **'Expense linked.'**
  String get sectionsExpenseLinked;

  /// No description provided for @sectionsExpenseSplitCount.
  ///
  /// In en, this message translates to:
  /// **'split among {count} people'**
  String sectionsExpenseSplitCount(int count);

  /// No description provided for @sectionsExpenseLinkError.
  ///
  /// In en, this message translates to:
  /// **'Expense created but not linked: link it with “Link existing expense”.'**
  String get sectionsExpenseLinkError;

  /// No description provided for @sectionsExpensePickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a shared expense'**
  String get sectionsExpensePickTitle;

  /// No description provided for @sectionsExpensePickEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no shared expenses to link.'**
  String get sectionsExpensePickEmpty;

  /// No description provided for @sectionsExpenseLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the expenses.'**
  String get sectionsExpenseLoadError;

  /// No description provided for @sectionsExpenseNotVisible.
  ///
  /// In en, this message translates to:
  /// **'Linked expense not visible to you.'**
  String get sectionsExpenseNotVisible;

  /// No description provided for @sectionsExpenseLinkedTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense: {title}'**
  String sectionsExpenseLinkedTitle(String title);

  /// No description provided for @sectionsDateNone.
  ///
  /// In en, this message translates to:
  /// **'no date'**
  String get sectionsDateNone;

  /// No description provided for @sectionsTimeNone.
  ///
  /// In en, this message translates to:
  /// **'no time'**
  String get sectionsTimeNone;

  /// No description provided for @sectionsClear.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sectionsClear;

  /// No description provided for @sectionsCost.
  ///
  /// In en, this message translates to:
  /// **'Expected cost'**
  String get sectionsCost;

  /// No description provided for @sectionsCostCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get sectionsCostCurrency;

  /// No description provided for @sectionsCostHint.
  ///
  /// In en, this message translates to:
  /// **'Optional: it will be the starting amount of “Create expense”.'**
  String get sectionsCostHint;

  /// No description provided for @sectionsCostEstimated.
  ///
  /// In en, this message translates to:
  /// **'Expected cost: {amount}'**
  String sectionsCostEstimated(String amount);

  /// No description provided for @sectionsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get sectionsAll;

  /// No description provided for @sectionsUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get sectionsUpcoming;

  /// No description provided for @sectionsPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get sectionsPast;

  /// No description provided for @sectionsSortFirst.
  ///
  /// In en, this message translates to:
  /// **'Earliest first'**
  String get sectionsSortFirst;

  /// No description provided for @sectionsSortLast.
  ///
  /// In en, this message translates to:
  /// **'Latest first'**
  String get sectionsSortLast;

  /// No description provided for @sectionsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters.'**
  String get sectionsNoMatch;

  /// No description provided for @sectionsStatusToBook.
  ///
  /// In en, this message translates to:
  /// **'To book'**
  String get sectionsStatusToBook;

  /// No description provided for @sectionsStatusBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get sectionsStatusBooked;

  /// No description provided for @sectionsStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get sectionsStatusCancelled;

  /// No description provided for @sectionsBlockStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sectionsBlockStatus;

  /// No description provided for @sectionsBlockNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get sectionsBlockNotes;

  /// No description provided for @sectionsBlockCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get sectionsBlockCost;

  /// No description provided for @sectionsNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get sectionsNotes;

  /// No description provided for @sectionsLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get sectionsLink;

  /// No description provided for @sectionsBookingCode.
  ///
  /// In en, this message translates to:
  /// **'Booking code'**
  String get sectionsBookingCode;

  /// No description provided for @sectionsBookingCodeValue.
  ///
  /// In en, this message translates to:
  /// **'Code: {code}'**
  String sectionsBookingCodeValue(String code);

  /// No description provided for @sectionsFormerMember.
  ///
  /// In en, this message translates to:
  /// **'Former traveler'**
  String get sectionsFormerMember;

  /// No description provided for @sectionsErrRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill in “{field}”.'**
  String sectionsErrRequired(String field);

  /// No description provided for @sectionsErrTooLong.
  ///
  /// In en, this message translates to:
  /// **'Text too long (at most {max} characters).'**
  String sectionsErrTooLong(int max);

  /// No description provided for @sectionsErrLink.
  ///
  /// In en, this message translates to:
  /// **'The link must start with http:// or https:// and contain no spaces.'**
  String get sectionsErrLink;

  /// No description provided for @sectionsErrCost.
  ///
  /// In en, this message translates to:
  /// **'Invalid expected cost: enter an amount above zero in the currency format.'**
  String get sectionsErrCost;

  /// No description provided for @sectionsErrMembers.
  ///
  /// In en, this message translates to:
  /// **'At most 50 travelers.'**
  String get sectionsErrMembers;

  /// No description provided for @sectionsErrExpense.
  ///
  /// In en, this message translates to:
  /// **'Invalid linked expense.'**
  String get sectionsErrExpense;

  /// No description provided for @sectionsErrPlace.
  ///
  /// In en, this message translates to:
  /// **'Invalid place.'**
  String get sectionsErrPlace;

  /// No description provided for @transportAdd.
  ///
  /// In en, this message translates to:
  /// **'Add transport'**
  String get transportAdd;

  /// No description provided for @transportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transport yet: add the flights, trains, buses, ferries, rentals and transfers of the trip.'**
  String get transportEmpty;

  /// No description provided for @transportEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New transport'**
  String get transportEditorNewTitle;

  /// No description provided for @transportEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit transport'**
  String get transportEditorEditTitle;

  /// No description provided for @transportTypeFlight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get transportTypeFlight;

  /// No description provided for @transportTypeTrain.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get transportTypeTrain;

  /// No description provided for @transportTypeBus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get transportTypeBus;

  /// No description provided for @transportTypeFerry.
  ///
  /// In en, this message translates to:
  /// **'Ferry'**
  String get transportTypeFerry;

  /// No description provided for @transportTypeCarRental.
  ///
  /// In en, this message translates to:
  /// **'Car rental'**
  String get transportTypeCarRental;

  /// No description provided for @transportTypeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transportTypeTransfer;

  /// No description provided for @transportTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get transportTypeOther;

  /// No description provided for @transportBlockType.
  ///
  /// In en, this message translates to:
  /// **'Type and status'**
  String get transportBlockType;

  /// No description provided for @transportBlockRoute.
  ///
  /// In en, this message translates to:
  /// **'From / to'**
  String get transportBlockRoute;

  /// No description provided for @transportBlockTimes.
  ///
  /// In en, this message translates to:
  /// **'Departure and arrival'**
  String get transportBlockTimes;

  /// No description provided for @transportBlockService.
  ///
  /// In en, this message translates to:
  /// **'Company, seats and passengers'**
  String get transportBlockService;

  /// No description provided for @transportBlockBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get transportBlockBooking;

  /// No description provided for @transportFrom.
  ///
  /// In en, this message translates to:
  /// **'From (departure place)'**
  String get transportFrom;

  /// No description provided for @transportTo.
  ///
  /// In en, this message translates to:
  /// **'To (arrival place)'**
  String get transportTo;

  /// No description provided for @transportDepartureDay.
  ///
  /// In en, this message translates to:
  /// **'Departure day'**
  String get transportDepartureDay;

  /// No description provided for @transportDepartureTime.
  ///
  /// In en, this message translates to:
  /// **'Departure time'**
  String get transportDepartureTime;

  /// No description provided for @transportArrivalDay.
  ///
  /// In en, this message translates to:
  /// **'Arrival day'**
  String get transportArrivalDay;

  /// No description provided for @transportArrivalTime.
  ///
  /// In en, this message translates to:
  /// **'Arrival time'**
  String get transportArrivalTime;

  /// No description provided for @transportTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get transportTimeZone;

  /// No description provided for @transportTimeZoneNone.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get transportTimeZoneNone;

  /// No description provided for @transportCarrier.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get transportCarrier;

  /// No description provided for @transportNumber.
  ///
  /// In en, this message translates to:
  /// **'Number (flight, train…)'**
  String get transportNumber;

  /// No description provided for @transportPassengers.
  ///
  /// In en, this message translates to:
  /// **'Passengers'**
  String get transportPassengers;

  /// No description provided for @transportBookedVia.
  ///
  /// In en, this message translates to:
  /// **'Booked on'**
  String get transportBookedVia;

  /// No description provided for @transportBookingLink.
  ///
  /// In en, this message translates to:
  /// **'Booking link'**
  String get transportBookingLink;

  /// No description provided for @transportDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration: {duration}'**
  String transportDuration(String duration);

  /// No description provided for @transportSeatsValue.
  ///
  /// In en, this message translates to:
  /// **'Seats: {seats}'**
  String transportSeatsValue(String seats);

  /// No description provided for @transportStops.
  ///
  /// In en, this message translates to:
  /// **'Stops'**
  String get transportStops;

  /// No description provided for @transportStopsNone.
  ///
  /// In en, this message translates to:
  /// **'No stops'**
  String get transportStopsNone;

  /// No description provided for @transportStopNumber.
  ///
  /// In en, this message translates to:
  /// **'Stop {number}'**
  String transportStopNumber(int number);

  /// No description provided for @transportStopPlace.
  ///
  /// In en, this message translates to:
  /// **'Stop place'**
  String get transportStopPlace;

  /// No description provided for @transportStopAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a stop'**
  String get transportStopAdd;

  /// No description provided for @transportStopRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the stop'**
  String get transportStopRemove;

  /// No description provided for @transportStopsValue.
  ///
  /// In en, this message translates to:
  /// **'Stops: {stops}'**
  String transportStopsValue(String stops);

  /// No description provided for @transportBookedViaValue.
  ///
  /// In en, this message translates to:
  /// **'Booked on {name}'**
  String transportBookedViaValue(String name);

  /// No description provided for @transportPassengersValue.
  ///
  /// In en, this message translates to:
  /// **'Passengers: {names}'**
  String transportPassengersValue(String names);

  /// No description provided for @transportWarningTight.
  ///
  /// In en, this message translates to:
  /// **'Tight connection: {minutes} min between “{first}” and “{second}”.'**
  String transportWarningTight(int minutes, String first, String second);

  /// No description provided for @transportWarningOverlap.
  ///
  /// In en, this message translates to:
  /// **'“{first}” arrives after “{second}” leaves.'**
  String transportWarningOverlap(String first, String second);

  /// No description provided for @transportWarningHint.
  ///
  /// In en, this message translates to:
  /// **'Just a notice: check times and time zones.'**
  String get transportWarningHint;

  /// No description provided for @transportErrArrival.
  ///
  /// In en, this message translates to:
  /// **'The arrival cannot be before the departure.'**
  String get transportErrArrival;

  /// No description provided for @transportErrTime.
  ///
  /// In en, this message translates to:
  /// **'Invalid time.'**
  String get transportErrTime;

  /// No description provided for @transportErrTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Invalid time zone.'**
  String get transportErrTimeZone;

  /// No description provided for @reservationAdd.
  ///
  /// In en, this message translates to:
  /// **'Add booking'**
  String get reservationAdd;

  /// No description provided for @pasteTitle.
  ///
  /// In en, this message translates to:
  /// **'Paste a confirmation'**
  String get pasteTitle;

  /// No description provided for @pasteButton.
  ///
  /// In en, this message translates to:
  /// **'Paste a confirmation (text)'**
  String get pasteButton;

  /// No description provided for @pasteIntro.
  ///
  /// In en, this message translates to:
  /// **'Paste the text of the confirmation email. We read dates, times and codes: you check and save. No AI, nothing sent anywhere.'**
  String get pasteIntro;

  /// No description provided for @pasteField.
  ///
  /// In en, this message translates to:
  /// **'Confirmation text'**
  String get pasteField;

  /// No description provided for @pasteFound.
  ///
  /// In en, this message translates to:
  /// **'Found:'**
  String get pasteFound;

  /// No description provided for @pasteFlights.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 flight} other{{count} flights}}'**
  String pasteFlights(int count);

  /// No description provided for @pasteCode.
  ///
  /// In en, this message translates to:
  /// **'code {code}'**
  String pasteCode(String code);

  /// No description provided for @pasteGoesTo.
  ///
  /// In en, this message translates to:
  /// **'It goes in {section}.'**
  String pasteGoesTo(String section);

  /// No description provided for @pasteNothing.
  ///
  /// In en, this message translates to:
  /// **'I can\'t find dates, times or codes: you can fill it in by hand.'**
  String get pasteNothing;

  /// No description provided for @pasteSave.
  ///
  /// In en, this message translates to:
  /// **'Check and save'**
  String get pasteSave;

  /// No description provided for @pasteHikari.
  ///
  /// In en, this message translates to:
  /// **'Let me show you how: five steps and you\'re done.'**
  String get pasteHikari;

  /// No description provided for @pasteIntroV2.
  ///
  /// In en, this message translates to:
  /// **'Paste the confirmation email or load the PDF. We read dates, times and codes: you check and save. No AI, nothing sent anywhere.'**
  String get pasteIntroV2;

  /// No description provided for @pasteStep1.
  ///
  /// In en, this message translates to:
  /// **'Open the confirmation email (Booking, airline, etc.).'**
  String get pasteStep1;

  /// No description provided for @pasteStep2.
  ///
  /// In en, this message translates to:
  /// **'Select all the text of the email (computer: Ctrl+A; phone: press and hold > Select all).'**
  String get pasteStep2;

  /// No description provided for @pasteStep3.
  ///
  /// In en, this message translates to:
  /// **'Copy (Ctrl+C or Copy).'**
  String get pasteStep3;

  /// No description provided for @pasteStep4.
  ///
  /// In en, this message translates to:
  /// **'Come back here and paste into the box (Ctrl+V, press and hold > Paste, or the Paste button).'**
  String get pasteStep4;

  /// No description provided for @pasteStep5.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Check and save\": you see the fields found and fix them before saving.'**
  String get pasteStep5;

  /// No description provided for @pasteExampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Example of what we read'**
  String get pasteExampleTitle;

  /// No description provided for @pasteExample.
  ///
  /// In en, this message translates to:
  /// **'Booking ref: XK7P2Q\nAY1772 VCE 10:40 → HEL 14:45\nAY61 HEL 17:25 → HND 08:45+1'**
  String get pasteExample;

  /// No description provided for @pasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteFromClipboard;

  /// No description provided for @pasteClipboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'The browser won\'t let me read the clipboard: use Ctrl+V or press and hold > Paste.'**
  String get pasteClipboardEmpty;

  /// No description provided for @pastePdf.
  ///
  /// In en, this message translates to:
  /// **'Load a PDF'**
  String get pastePdf;

  /// No description provided for @pastePdfNothing.
  ///
  /// In en, this message translates to:
  /// **'I can\'t read the text of this PDF: open it, copy the text and paste it here.'**
  String get pastePdfNothing;

  /// No description provided for @noteAutoBadge.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get noteAutoBadge;

  /// No description provided for @noteAutoTaxiTitle.
  ///
  /// In en, this message translates to:
  /// **'Addresses for the taxi'**
  String get noteAutoTaxiTitle;

  /// No description provided for @noteAutoTaxiSource.
  ///
  /// In en, this message translates to:
  /// **'Updates by itself · from Stays'**
  String get noteAutoTaxiSource;

  /// No description provided for @noteAutoEmergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency numbers'**
  String get noteAutoEmergencyTitle;

  /// No description provided for @noteAutoEmergencySource.
  ///
  /// In en, this message translates to:
  /// **'Updates by itself · from the trip country'**
  String get noteAutoEmergencySource;

  /// No description provided for @noteAddEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty note'**
  String get noteAddEmpty;

  /// No description provided for @noteAddEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Write the title and text yourself'**
  String get noteAddEmptyHint;

  /// No description provided for @noteAddTemplate.
  ///
  /// In en, this message translates to:
  /// **'From a template'**
  String get noteAddTemplate;

  /// No description provided for @noteAddTemplateHint.
  ///
  /// In en, this message translates to:
  /// **'Useful info, phrases, contacts, to do'**
  String get noteAddTemplateHint;

  /// No description provided for @sectionsViewLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get sectionsViewLine;

  /// No description provided for @transportLineStops.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{direct} =1{1 stop in {place}} other{{count} stops}}'**
  String transportLineStops(int count, String place);

  /// No description provided for @transportLineCode.
  ///
  /// In en, this message translates to:
  /// **'Code {code}'**
  String transportLineCode(String code);

  /// No description provided for @transportLineOutbound.
  ///
  /// In en, this message translates to:
  /// **'Outbound'**
  String get transportLineOutbound;

  /// No description provided for @transportLineReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get transportLineReturn;

  /// No description provided for @pasteHintShort.
  ///
  /// In en, this message translates to:
  /// **'From the email: dates, times and codes, no AI'**
  String get pasteHintShort;

  /// No description provided for @reservationEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet: add tickets, entries, tours and excursions.'**
  String get reservationEmpty;

  /// No description provided for @reservationEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New booking'**
  String get reservationEditorNewTitle;

  /// No description provided for @reservationEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit booking'**
  String get reservationEditorEditTitle;

  /// No description provided for @reservationCategoryTicket.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get reservationCategoryTicket;

  /// No description provided for @reservationCategoryEntry.
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get reservationCategoryEntry;

  /// No description provided for @reservationCategoryTour.
  ///
  /// In en, this message translates to:
  /// **'Tour'**
  String get reservationCategoryTour;

  /// No description provided for @reservationCategoryExcursion.
  ///
  /// In en, this message translates to:
  /// **'Excursion'**
  String get reservationCategoryExcursion;

  /// No description provided for @reservationCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reservationCategoryOther;

  /// No description provided for @reservationBlockMain.
  ///
  /// In en, this message translates to:
  /// **'Name, category and status'**
  String get reservationBlockMain;

  /// No description provided for @reservationBlockWhenWhere.
  ///
  /// In en, this message translates to:
  /// **'When and where'**
  String get reservationBlockWhenWhere;

  /// No description provided for @reservationBlockBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking and participants'**
  String get reservationBlockBooking;

  /// No description provided for @reservationName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get reservationName;

  /// No description provided for @reservationDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get reservationDay;

  /// No description provided for @reservationTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reservationTime;

  /// No description provided for @reservationPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get reservationPlace;

  /// No description provided for @reservationLink.
  ///
  /// In en, this message translates to:
  /// **'Booking link'**
  String get reservationLink;

  /// No description provided for @reservationParticipants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get reservationParticipants;

  /// No description provided for @reservationPolicy.
  ///
  /// In en, this message translates to:
  /// **'Cancellation policy'**
  String get reservationPolicy;

  /// No description provided for @reservationParticipantsValue.
  ///
  /// In en, this message translates to:
  /// **'Participants: {names}'**
  String reservationParticipantsValue(String names);

  /// No description provided for @reservationPolicyValue.
  ///
  /// In en, this message translates to:
  /// **'Cancellation: {policy}'**
  String reservationPolicyValue(String policy);

  /// No description provided for @restaurantAdd.
  ///
  /// In en, this message translates to:
  /// **'Add restaurant'**
  String get restaurantAdd;

  /// No description provided for @restaurantEmpty.
  ///
  /// In en, this message translates to:
  /// **'No restaurants yet: add places to eat and vote on them together.'**
  String get restaurantEmpty;

  /// No description provided for @restaurantEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New restaurant'**
  String get restaurantEditorNewTitle;

  /// No description provided for @restaurantEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit restaurant'**
  String get restaurantEditorEditTitle;

  /// No description provided for @restaurantStatusToTry.
  ///
  /// In en, this message translates to:
  /// **'To try'**
  String get restaurantStatusToTry;

  /// No description provided for @restaurantStatusBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get restaurantStatusBooked;

  /// No description provided for @restaurantStatusTried.
  ///
  /// In en, this message translates to:
  /// **'Tried'**
  String get restaurantStatusTried;

  /// No description provided for @restaurantBlockPlace.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get restaurantBlockPlace;

  /// No description provided for @restaurantBlockKind.
  ///
  /// In en, this message translates to:
  /// **'Status, cuisine and price'**
  String get restaurantBlockKind;

  /// No description provided for @restaurantBlockReservation.
  ///
  /// In en, this message translates to:
  /// **'Reservation'**
  String get restaurantBlockReservation;

  /// No description provided for @restaurantName.
  ///
  /// In en, this message translates to:
  /// **'Restaurant name'**
  String get restaurantName;

  /// No description provided for @restaurantPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get restaurantPhone;

  /// No description provided for @restaurantWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get restaurantWebsite;

  /// No description provided for @restaurantCuisine.
  ///
  /// In en, this message translates to:
  /// **'Cuisine (e.g. ramen, sushi)'**
  String get restaurantCuisine;

  /// No description provided for @restaurantParty.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get restaurantParty;

  /// No description provided for @restaurantPartyValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String restaurantPartyValue(int count);

  /// No description provided for @restaurantVotesTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No votes: choose yours} =1{1 vote} other{{count} votes}}'**
  String restaurantVotesTitle(int count);

  /// No description provided for @restaurantSortVotes.
  ///
  /// In en, this message translates to:
  /// **'Most voted'**
  String get restaurantSortVotes;

  /// No description provided for @restaurantSortName.
  ///
  /// In en, this message translates to:
  /// **'By name'**
  String get restaurantSortName;

  /// No description provided for @restaurantSortDate.
  ///
  /// In en, this message translates to:
  /// **'By reservation'**
  String get restaurantSortDate;

  /// No description provided for @restaurantErrPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone: use digits, spaces and + ( ) . / -'**
  String get restaurantErrPhone;

  /// No description provided for @restaurantErrParty.
  ///
  /// In en, this message translates to:
  /// **'People: enter a number from 1 to 100.'**
  String get restaurantErrParty;

  /// No description provided for @savedPlaceAdd.
  ///
  /// In en, this message translates to:
  /// **'Save a place'**
  String get savedPlaceAdd;

  /// No description provided for @savedPlaceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved places: search on Google or paste a Google Maps link.'**
  String get savedPlaceEmpty;

  /// No description provided for @savedPlaceEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New saved place'**
  String get savedPlaceEditorNewTitle;

  /// No description provided for @savedPlaceEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit saved place'**
  String get savedPlaceEditorEditTitle;

  /// No description provided for @savedPlaceBlockPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get savedPlaceBlockPlace;

  /// No description provided for @savedPlaceBlockCategory.
  ///
  /// In en, this message translates to:
  /// **'Category and notes'**
  String get savedPlaceBlockCategory;

  /// No description provided for @savedPlaceName.
  ///
  /// In en, this message translates to:
  /// **'Place name'**
  String get savedPlaceName;

  /// No description provided for @savedPlaceMapsLink.
  ///
  /// In en, this message translates to:
  /// **'Google Maps link'**
  String get savedPlaceMapsLink;

  /// No description provided for @savedPlaceMapsLinkHint.
  ///
  /// In en, this message translates to:
  /// **'Optional: pasting the link fills the name and position when available.'**
  String get savedPlaceMapsLinkHint;

  /// No description provided for @savedPlaceAddedBy.
  ///
  /// In en, this message translates to:
  /// **'Added by {name}'**
  String savedPlaceAddedBy(String name);

  /// No description provided for @savedPlaceCategorySight.
  ///
  /// In en, this message translates to:
  /// **'To see'**
  String get savedPlaceCategorySight;

  /// No description provided for @savedPlaceCategoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get savedPlaceCategoryFood;

  /// No description provided for @savedPlaceCategoryShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get savedPlaceCategoryShopping;

  /// No description provided for @savedPlaceCategoryNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get savedPlaceCategoryNature;

  /// No description provided for @savedPlaceCategoryNightlife.
  ///
  /// In en, this message translates to:
  /// **'Nightlife'**
  String get savedPlaceCategoryNightlife;

  /// No description provided for @savedPlaceCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get savedPlaceCategoryOther;

  /// No description provided for @savedPlaceBlockVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get savedPlaceBlockVisit;

  /// No description provided for @savedPlacePriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get savedPlacePriority;

  /// No description provided for @savedPlaceVisited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get savedPlaceVisited;

  /// No description provided for @savedPlaceDay.
  ///
  /// In en, this message translates to:
  /// **'Planned day'**
  String get savedPlaceDay;

  /// No description provided for @savedPlaceArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get savedPlaceArea;

  /// No description provided for @savedPlaceAreaHint.
  ///
  /// In en, this message translates to:
  /// **'Neighbourhood or area, to group places close to each other.'**
  String get savedPlaceAreaHint;

  /// No description provided for @savedPlaceMinutes.
  ///
  /// In en, this message translates to:
  /// **'Visit time (minutes)'**
  String get savedPlaceMinutes;

  /// No description provided for @savedPlaceEntryPrice.
  ///
  /// In en, this message translates to:
  /// **'Entry price per person'**
  String get savedPlaceEntryPrice;

  /// No description provided for @savedPlaceTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets link'**
  String get savedPlaceTickets;

  /// No description provided for @savedPlaceErrMinutes.
  ///
  /// In en, this message translates to:
  /// **'Visit time: from 1 to 1440 minutes.'**
  String get savedPlaceErrMinutes;

  /// No description provided for @savedPlaceNoArea.
  ///
  /// In en, this message translates to:
  /// **'No area'**
  String get savedPlaceNoArea;

  /// No description provided for @savedPlaceNoDay.
  ///
  /// In en, this message translates to:
  /// **'No day'**
  String get savedPlaceNoDay;

  /// No description provided for @savedPlaceFilterTodo.
  ///
  /// In en, this message translates to:
  /// **'To visit'**
  String get savedPlaceFilterTodo;

  /// No description provided for @savedPlaceFilterDone.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get savedPlaceFilterDone;

  /// No description provided for @savedPlaceSortPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get savedPlaceSortPriority;

  /// No description provided for @savedPlaceGroupArea.
  ///
  /// In en, this message translates to:
  /// **'By area'**
  String get savedPlaceGroupArea;

  /// No description provided for @savedPlaceGroupDay.
  ///
  /// In en, this message translates to:
  /// **'By day'**
  String get savedPlaceGroupDay;

  /// No description provided for @savedPlaceMinutesValue.
  ///
  /// In en, this message translates to:
  /// **'Visit: {value}'**
  String savedPlaceMinutesValue(String value);

  /// No description provided for @savedPlaceEntryPriceValue.
  ///
  /// In en, this message translates to:
  /// **'Entry: {value} per person'**
  String savedPlaceEntryPriceValue(String value);

  /// No description provided for @savedPlaceMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String savedPlaceMinutesShort(int count);

  /// No description provided for @savedPlaceHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String savedPlaceHoursShort(int count);

  /// No description provided for @noteAdd.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get noteAdd;

  /// No description provided for @noteEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notes: write reminders, checklists or the useful info of the trip.'**
  String get noteEmpty;

  /// No description provided for @noteEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get noteEditorNewTitle;

  /// No description provided for @noteEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get noteEditorEditTitle;

  /// No description provided for @noteBlockText.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteBlockText;

  /// No description provided for @noteBlockChecklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get noteBlockChecklist;

  /// No description provided for @noteTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get noteTitle;

  /// No description provided for @noteBody.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get noteBody;

  /// No description provided for @noteShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get noteShared;

  /// No description provided for @notePrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get notePrivate;

  /// No description provided for @notePinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get notePinned;

  /// No description provided for @notePrivateSwitch.
  ///
  /// In en, this message translates to:
  /// **'Private note'**
  String get notePrivateSwitch;

  /// No description provided for @notePrivateHint.
  ///
  /// In en, this message translates to:
  /// **'Only its author can read it; the other travelers do not see it.'**
  String get notePrivateHint;

  /// No description provided for @notePinnedSwitch.
  ///
  /// In en, this message translates to:
  /// **'Pin to the top'**
  String get notePinnedSwitch;

  /// No description provided for @noteItemHint.
  ///
  /// In en, this message translates to:
  /// **'Checklist item'**
  String get noteItemHint;

  /// No description provided for @noteItemAdd.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get noteItemAdd;

  /// No description provided for @noteChecklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String noteChecklistProgress(int done, int total);

  /// No description provided for @noteTemplateUseful.
  ///
  /// In en, this message translates to:
  /// **'Use the “Useful info” template'**
  String get noteTemplateUseful;

  /// No description provided for @noteTemplateUsefulTitle.
  ///
  /// In en, this message translates to:
  /// **'Useful info'**
  String get noteTemplateUsefulTitle;

  /// No description provided for @noteTemplateUsefulBody.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi (network): \nWi-Fi password: \nStay address: \nEmergency number: 112\nEmbassy or consulate: \nTravel insurance: \nTaxi: '**
  String get noteTemplateUsefulBody;

  /// No description provided for @noteErrChecklist.
  ///
  /// In en, this message translates to:
  /// **'The checklist can have at most 100 items.'**
  String get noteErrChecklist;

  /// No description provided for @noteTemplatePhrases.
  ///
  /// In en, this message translates to:
  /// **'Use the «Useful phrases» template'**
  String get noteTemplatePhrases;

  /// No description provided for @noteTemplatePhrasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Useful phrases'**
  String get noteTemplatePhrasesTitle;

  /// No description provided for @noteTemplatePhrasesBody.
  ///
  /// In en, this message translates to:
  /// **'# Useful phrases\n- Hello / Good morning: \n- Thank you: \n- Excuse me: \n- How much is it?: \n- Where is the toilet?: \n- The bill, please: \n- I\'m allergic to: \n- Help!: '**
  String get noteTemplatePhrasesBody;

  /// No description provided for @noteTemplateContacts.
  ///
  /// In en, this message translates to:
  /// **'Use the «Contacts» template'**
  String get noteTemplateContacts;

  /// No description provided for @noteTemplateContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get noteTemplateContactsTitle;

  /// No description provided for @noteTemplateContactsBody.
  ///
  /// In en, this message translates to:
  /// **'# Contacts\n- Emergency: 112\n- Embassy or consulate: \n- Accommodation: \n- Travel insurance: \n- Airline: \n- Taxi: \n- Contact at home: '**
  String get noteTemplateContactsBody;

  /// No description provided for @noteFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Title (line starting with #)'**
  String get noteFormatTitle;

  /// No description provided for @noteFormatList.
  ///
  /// In en, this message translates to:
  /// **'Bulleted list'**
  String get noteFormatList;

  /// No description provided for @noteFormatBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get noteFormatBold;

  /// No description provided for @noteBlockLink.
  ///
  /// In en, this message translates to:
  /// **'Linked to'**
  String get noteBlockLink;

  /// No description provided for @noteLinkNone.
  ///
  /// In en, this message translates to:
  /// **'No linked element'**
  String get noteLinkNone;

  /// No description provided for @noteLinkPick.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get noteLinkPick;

  /// No description provided for @noteLinkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the link'**
  String get noteLinkRemove;

  /// No description provided for @noteLinkEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stay, transport, booking, restaurant or place in the trip.'**
  String get noteLinkEmpty;

  /// No description provided for @noteLinkedTo.
  ///
  /// In en, this message translates to:
  /// **'Linked to {name} ({section})'**
  String noteLinkedTo(String name, String section);

  /// No description provided for @shoppingTabItems.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get shoppingTabItems;

  /// No description provided for @shoppingTabPacking.
  ///
  /// In en, this message translates to:
  /// **'Packing'**
  String get shoppingTabPacking;

  /// No description provided for @shoppingAdd.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get shoppingAdd;

  /// No description provided for @shoppingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to buy yet: add gifts, souvenirs and things you need.'**
  String get shoppingEmpty;

  /// No description provided for @shoppingEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get shoppingEditorNewTitle;

  /// No description provided for @shoppingEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get shoppingEditorEditTitle;

  /// No description provided for @shoppingBlockItem.
  ///
  /// In en, this message translates to:
  /// **'What and for whom'**
  String get shoppingBlockItem;

  /// No description provided for @shoppingName.
  ///
  /// In en, this message translates to:
  /// **'What'**
  String get shoppingName;

  /// No description provided for @shoppingFor.
  ///
  /// In en, this message translates to:
  /// **'For whom'**
  String get shoppingFor;

  /// No description provided for @shoppingForValue.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String shoppingForValue(String name);

  /// No description provided for @shoppingForText.
  ///
  /// In en, this message translates to:
  /// **'For whom (written by you)'**
  String get shoppingForText;

  /// No description provided for @shoppingForTextHint.
  ///
  /// In en, this message translates to:
  /// **'Also someone who is not travelling, e.g. «Grandma».'**
  String get shoppingForTextHint;

  /// No description provided for @shoppingPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get shoppingPriority;

  /// No description provided for @shoppingBoughtBy.
  ///
  /// In en, this message translates to:
  /// **'Bought by {name}'**
  String shoppingBoughtBy(String name);

  /// No description provided for @shoppingWhere.
  ///
  /// In en, this message translates to:
  /// **'Where (shop or area)'**
  String get shoppingWhere;

  /// No description provided for @shoppingBought.
  ///
  /// In en, this message translates to:
  /// **'Bought'**
  String get shoppingBought;

  /// No description provided for @shoppingToBuy.
  ///
  /// In en, this message translates to:
  /// **'To buy'**
  String get shoppingToBuy;

  /// No description provided for @shoppingBudget.
  ///
  /// In en, this message translates to:
  /// **'Estimated budget'**
  String get shoppingBudget;

  /// No description provided for @shoppingPrice.
  ///
  /// In en, this message translates to:
  /// **'Real price'**
  String get shoppingPrice;

  /// No description provided for @shoppingBudgetValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated budget: {amount}'**
  String shoppingBudgetValue(String amount);

  /// No description provided for @shoppingPriceValue.
  ///
  /// In en, this message translates to:
  /// **'Real price: {amount}'**
  String shoppingPriceValue(String amount);

  /// No description provided for @packingAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to packing list'**
  String get packingAdd;

  /// No description provided for @packingEmpty.
  ///
  /// In en, this message translates to:
  /// **'The packing list is empty: add what to bring, per person or for everyone.'**
  String get packingEmpty;

  /// No description provided for @packingEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New packing item'**
  String get packingEditorNewTitle;

  /// No description provided for @packingEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit packing item'**
  String get packingEditorEditTitle;

  /// No description provided for @packingBlockItem.
  ///
  /// In en, this message translates to:
  /// **'What to bring'**
  String get packingBlockItem;

  /// No description provided for @packingFor.
  ///
  /// In en, this message translates to:
  /// **'For whom (none = everyone)'**
  String get packingFor;

  /// No description provided for @packingForEveryone.
  ///
  /// In en, this message translates to:
  /// **'For everyone'**
  String get packingForEveryone;

  /// No description provided for @packingQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get packingQuantity;

  /// No description provided for @packingPacked.
  ///
  /// In en, this message translates to:
  /// **'Packed'**
  String get packingPacked;

  /// No description provided for @packingToPack.
  ///
  /// In en, this message translates to:
  /// **'To pack'**
  String get packingToPack;

  /// No description provided for @packingErrQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity: enter a number from 1 to 99.'**
  String get packingErrQuantity;

  /// No description provided for @memoryAdd.
  ///
  /// In en, this message translates to:
  /// **'New memory'**
  String get memoryAdd;

  /// No description provided for @memoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No memories yet: write the diary of each day or link the photo album.'**
  String get memoryEmpty;

  /// No description provided for @memoryEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New memory'**
  String get memoryEditorNewTitle;

  /// No description provided for @memoryEditorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit memory'**
  String get memoryEditorEditTitle;

  /// No description provided for @memoryBlockKind.
  ///
  /// In en, this message translates to:
  /// **'Kind of memory'**
  String get memoryBlockKind;

  /// No description provided for @memoryDiary.
  ///
  /// In en, this message translates to:
  /// **'Day diary'**
  String get memoryDiary;

  /// No description provided for @memoryAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get memoryAlbum;

  /// No description provided for @memoryViewDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get memoryViewDiary;

  /// No description provided for @memoryViewPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get memoryViewPhotos;

  /// No description provided for @memoryOpenDrive.
  ///
  /// In en, this message translates to:
  /// **'Open the Drive folder'**
  String get memoryOpenDrive;

  /// No description provided for @memoryEveningKicker.
  ///
  /// In en, this message translates to:
  /// **'During the trip · every evening'**
  String get memoryEveningKicker;

  /// No description provided for @memoryEveningTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s memory'**
  String get memoryEveningTitle;

  /// No description provided for @memoryEveningDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {date}'**
  String memoryEveningDay(int day, String date);

  /// No description provided for @memoryEveningQuestion.
  ///
  /// In en, this message translates to:
  /// **'How did today go?'**
  String get memoryEveningQuestion;

  /// No description provided for @memoryEveningCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} characters'**
  String memoryEveningCount(int count, int max);

  /// No description provided for @memoryEveningRating.
  ///
  /// In en, this message translates to:
  /// **'Rating of the day'**
  String get memoryEveningRating;

  /// No description provided for @memoryEveningPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos (they go in Drive)'**
  String get memoryEveningPhotos;

  /// No description provided for @memoryEveningSave.
  ///
  /// In en, this message translates to:
  /// **'Save the memory'**
  String get memoryEveningSave;

  /// No description provided for @memoryDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get memoryDay;

  /// No description provided for @memoryRating.
  ///
  /// In en, this message translates to:
  /// **'How the day went'**
  String get memoryRating;

  /// No description provided for @memoryMoment.
  ///
  /// In en, this message translates to:
  /// **'The moment of the day (one sentence)'**
  String get memoryMoment;

  /// No description provided for @memoryText.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get memoryText;

  /// No description provided for @memoryAlbumName.
  ///
  /// In en, this message translates to:
  /// **'Album name'**
  String get memoryAlbumName;

  /// No description provided for @memoryAlbumLink.
  ///
  /// In en, this message translates to:
  /// **'Album link'**
  String get memoryAlbumLink;

  /// No description provided for @memoryAlbumHint.
  ///
  /// In en, this message translates to:
  /// **'Photos stay in your service (Google Photos, iCloud…): only the link is saved here.'**
  String get memoryAlbumHint;

  /// No description provided for @memoryOpenAlbum.
  ///
  /// In en, this message translates to:
  /// **'Open the album'**
  String get memoryOpenAlbum;

  /// No description provided for @memoryWrittenBy.
  ///
  /// In en, this message translates to:
  /// **'Written by {name}'**
  String memoryWrittenBy(String name);

  /// No description provided for @memoryErrDate.
  ///
  /// In en, this message translates to:
  /// **'Choose the day of the diary.'**
  String get memoryErrDate;

  /// No description provided for @budgetExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export expenses'**
  String get budgetExportTitle;

  /// No description provided for @budgetExportCsv.
  ///
  /// In en, this message translates to:
  /// **'CSV for Excel'**
  String get budgetExportCsv;

  /// No description provided for @budgetExportPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF (print or save as PDF)'**
  String get budgetExportPdf;

  /// No description provided for @budgetExportError.
  ///
  /// In en, this message translates to:
  /// **'Export failed. If a new tab should open, allow pop-ups for this site.'**
  String get budgetExportError;

  /// No description provided for @budgetExportExpenseColumns.
  ///
  /// In en, this message translates to:
  /// **'Date|Expense|Category|Status|Type|Total|Currency|Paid by|Shares|Notes'**
  String get budgetExportExpenseColumns;

  /// No description provided for @budgetExportRefundColumns.
  ///
  /// In en, this message translates to:
  /// **'Refund of the expense|From|To|Amount|Currency|Status'**
  String get budgetExportRefundColumns;

  /// No description provided for @budgetExportTotalColumns.
  ///
  /// In en, this message translates to:
  /// **'Currency|Total of the expenses'**
  String get budgetExportTotalColumns;

  /// No description provided for @budgetExportPersonColumns.
  ///
  /// In en, this message translates to:
  /// **'Person|Currency|Share|Paid'**
  String get budgetExportPersonColumns;

  /// No description provided for @budgetExportPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get budgetExportPlanned;

  /// No description provided for @budgetExportOutstanding.
  ///
  /// In en, this message translates to:
  /// **'To pay'**
  String get budgetExportOutstanding;

  /// No description provided for @budgetExportPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get budgetExportPaid;

  /// No description provided for @budgetExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get budgetExportCancelled;

  /// No description provided for @budgetExportPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get budgetExportPersonal;

  /// No description provided for @budgetExportShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get budgetExportShared;

  /// No description provided for @budgetExportPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get budgetExportPending;

  /// No description provided for @budgetExportConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get budgetExportConfirmed;

  /// No description provided for @budgetExportRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get budgetExportRejected;

  /// No description provided for @budgetExportWrittenOff.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get budgetExportWrittenOff;

  /// No description provided for @uiEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get uiEdit;

  /// No description provided for @uiCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get uiCancel;

  /// No description provided for @formatZone.
  ///
  /// In en, this message translates to:
  /// **'time zone {offset}'**
  String formatZone(String offset);

  /// No description provided for @glossBucketList.
  ///
  /// In en, this message translates to:
  /// **'Bucket list'**
  String get glossBucketList;

  /// No description provided for @glossAudit.
  ///
  /// In en, this message translates to:
  /// **'Change log'**
  String get glossAudit;

  /// No description provided for @glossDebtsAndRefunds.
  ///
  /// In en, this message translates to:
  /// **'Balances and reimbursements'**
  String get glossDebtsAndRefunds;

  /// No description provided for @glossDebtsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open balances'**
  String get glossDebtsTitle;

  /// No description provided for @glossCfrWhy.
  ///
  /// In en, this message translates to:
  /// **'Only the inspiration for the Change log, not a rule for us.'**
  String get glossCfrWhy;

  /// No description provided for @glossBucketExists.
  ///
  /// In en, this message translates to:
  /// **'This idea is already in the Bucket list.'**
  String get glossBucketExists;

  /// No description provided for @glossBucketGone.
  ///
  /// In en, this message translates to:
  /// **'This idea no longer exists. Refresh the Bucket list.'**
  String get glossBucketGone;

  /// No description provided for @glossBucketChanged.
  ///
  /// In en, this message translates to:
  /// **'The idea was changed elsewhere. Refresh the Bucket list.'**
  String get glossBucketChanged;

  /// No description provided for @glossBucketRemain.
  ///
  /// In en, this message translates to:
  /// **'The idea will remain in the Bucket list.'**
  String get glossBucketRemain;

  /// No description provided for @glossBucketPlaceExists.
  ///
  /// In en, this message translates to:
  /// **'This Google Maps place is already in the Bucket list.'**
  String get glossBucketPlaceExists;

  /// No description provided for @uiConfirmAgain.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This cannot be undone.'**
  String get uiConfirmAgain;

  /// No description provided for @uiConfirmYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, confirm'**
  String get uiConfirmYes;

  /// No description provided for @filtersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersTitle;

  /// No description provided for @filtersActive.
  ///
  /// In en, this message translates to:
  /// **'Filters ({count})'**
  String filtersActive(int count);

  /// No description provided for @filtersActiveDot.
  ///
  /// In en, this message translates to:
  /// **'Filters · {count}'**
  String filtersActiveDot(int count);

  /// No description provided for @filtersShown.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total}'**
  String filtersShown(int shown, int total);

  /// No description provided for @filtersClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get filtersClear;

  /// No description provided for @filtersDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get filtersDone;

  /// No description provided for @filtersSort.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get filtersSort;

  /// No description provided for @sectionsFilterWhen.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get sectionsFilterWhen;

  /// No description provided for @sectionsFilterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get sectionsFilterCategory;

  /// No description provided for @sectionsFilterType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get sectionsFilterType;

  /// No description provided for @restaurantFilterPrice.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get restaurantFilterPrice;

  /// No description provided for @noteFilterVisibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get noteFilterVisibility;

  /// No description provided for @allergenGluten.
  ///
  /// In en, this message translates to:
  /// **'Gluten'**
  String get allergenGluten;

  /// No description provided for @allergenCrustaceans.
  ///
  /// In en, this message translates to:
  /// **'Crustaceans'**
  String get allergenCrustaceans;

  /// No description provided for @allergenEggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get allergenEggs;

  /// No description provided for @allergenFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get allergenFish;

  /// No description provided for @allergenPeanuts.
  ///
  /// In en, this message translates to:
  /// **'Peanuts'**
  String get allergenPeanuts;

  /// No description provided for @allergenSoy.
  ///
  /// In en, this message translates to:
  /// **'Soy'**
  String get allergenSoy;

  /// No description provided for @allergenMilk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get allergenMilk;

  /// No description provided for @allergenNuts.
  ///
  /// In en, this message translates to:
  /// **'Tree nuts'**
  String get allergenNuts;

  /// No description provided for @allergenCelery.
  ///
  /// In en, this message translates to:
  /// **'Celery'**
  String get allergenCelery;

  /// No description provided for @allergenMustard.
  ///
  /// In en, this message translates to:
  /// **'Mustard'**
  String get allergenMustard;

  /// No description provided for @allergenSesame.
  ///
  /// In en, this message translates to:
  /// **'Sesame'**
  String get allergenSesame;

  /// No description provided for @allergenSulphites.
  ///
  /// In en, this message translates to:
  /// **'Sulphites'**
  String get allergenSulphites;

  /// No description provided for @allergenLupin.
  ///
  /// In en, this message translates to:
  /// **'Lupin'**
  String get allergenLupin;

  /// No description provided for @allergenMolluscs.
  ///
  /// In en, this message translates to:
  /// **'Molluscs'**
  String get allergenMolluscs;

  /// No description provided for @dietVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get dietVegetarian;

  /// No description provided for @dietVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get dietVegan;

  /// No description provided for @dietHalal.
  ///
  /// In en, this message translates to:
  /// **'Halal'**
  String get dietHalal;

  /// No description provided for @dietKosher.
  ///
  /// In en, this message translates to:
  /// **'Kosher'**
  String get dietKosher;

  /// No description provided for @dietGlutenFree.
  ///
  /// In en, this message translates to:
  /// **'Gluten free'**
  String get dietGlutenFree;

  /// No description provided for @restaurantBlockFood.
  ///
  /// In en, this message translates to:
  /// **'Allergens and diet'**
  String get restaurantBlockFood;

  /// No description provided for @restaurantAllergensHint.
  ///
  /// In en, this message translates to:
  /// **'Allergens to tell the restaurant about (people\'s allergies are not saved).'**
  String get restaurantAllergensHint;

  /// No description provided for @restaurantAllergenNotes.
  ///
  /// In en, this message translates to:
  /// **'Allergen note'**
  String get restaurantAllergenNotes;

  /// No description provided for @restaurantDiets.
  ///
  /// In en, this message translates to:
  /// **'Diet'**
  String get restaurantDiets;

  /// No description provided for @restaurantAllergensValue.
  ///
  /// In en, this message translates to:
  /// **'To tell: {list}'**
  String restaurantAllergensValue(String list);

  /// No description provided for @restaurantFilterAllergens.
  ///
  /// In en, this message translates to:
  /// **'Allergens to tell'**
  String get restaurantFilterAllergens;

  /// No description provided for @restaurantFilterYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get restaurantFilterYes;

  /// No description provided for @restaurantFilterNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get restaurantFilterNo;

  /// No description provided for @restaurantTriedRating.
  ///
  /// In en, this message translates to:
  /// **'Rating after trying it'**
  String get restaurantTriedRating;

  /// No description provided for @restaurantTriedNote.
  ///
  /// In en, this message translates to:
  /// **'How it was'**
  String get restaurantTriedNote;

  /// No description provided for @restaurantErrRating.
  ///
  /// In en, this message translates to:
  /// **'Rating: from 1 to 5 stars.'**
  String get restaurantErrRating;

  /// No description provided for @sectionsHours.
  ///
  /// In en, this message translates to:
  /// **'Hours and prices'**
  String get sectionsHours;

  /// No description provided for @sectionsHoursNone.
  ///
  /// In en, this message translates to:
  /// **'Google has no opening hours for this place.'**
  String get sectionsHoursNone;

  /// No description provided for @sectionsHoursError.
  ///
  /// In en, this message translates to:
  /// **'Can\'t read the opening hours now. Try again later.'**
  String get sectionsHoursError;

  /// No description provided for @sectionsHoursSource.
  ///
  /// In en, this message translates to:
  /// **'Google hours and prices, read now and not saved: check them on the place\'s website.'**
  String get sectionsHoursSource;

  /// No description provided for @sectionsClosedDay.
  ///
  /// In en, this message translates to:
  /// **'Warning: it looks closed on {date}.'**
  String sectionsClosedDay(String date);

  /// No description provided for @sectionsClosedTime.
  ///
  /// In en, this message translates to:
  /// **'Warning: it looks closed on {date} at {time}.'**
  String sectionsClosedTime(String date, String time);

  /// No description provided for @sectionsGooglePrice.
  ///
  /// In en, this message translates to:
  /// **'Indicative price on Google: {range}'**
  String sectionsGooglePrice(String range);

  /// No description provided for @sectionsGooglePriceConverted.
  ///
  /// In en, this message translates to:
  /// **'About {range} at today\'s rate'**
  String sectionsGooglePriceConverted(String range);

  /// No description provided for @placesPhotoOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the photos'**
  String get placesPhotoOpen;

  /// No description provided for @placesPhotoShow.
  ///
  /// In en, this message translates to:
  /// **'Show photo'**
  String get placesPhotoShow;

  /// No description provided for @placesGoogleMark.
  ///
  /// In en, this message translates to:
  /// **'Google Maps'**
  String get placesGoogleMark;

  /// No description provided for @tripMoreChecklists.
  ///
  /// In en, this message translates to:
  /// **'Checklists'**
  String get tripMoreChecklists;

  /// No description provided for @tripMoreChecklistsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Packing, documents and things not to forget'**
  String get tripMoreChecklistsSubtitle;

  /// No description provided for @checklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Checklists'**
  String get checklistTitle;

  /// No description provided for @checklistAdd.
  ///
  /// In en, this message translates to:
  /// **'New checklist'**
  String get checklistAdd;

  /// No description provided for @checklistEmpty.
  ///
  /// In en, this message translates to:
  /// **'No checklists yet: start from a ready template like Packing.'**
  String get checklistEmpty;

  /// No description provided for @checklistTplPacking.
  ///
  /// In en, this message translates to:
  /// **'Packing'**
  String get checklistTplPacking;

  /// No description provided for @checklistTplDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get checklistTplDocuments;

  /// No description provided for @checklistTplBeforeTrip.
  ///
  /// In en, this message translates to:
  /// **'Before leaving'**
  String get checklistTplBeforeTrip;

  /// No description provided for @checklistTplLeavingHome.
  ///
  /// In en, this message translates to:
  /// **'Before leaving home'**
  String get checklistTplLeavingHome;

  /// No description provided for @checklistTplHealth.
  ///
  /// In en, this message translates to:
  /// **'Medicines and hygiene'**
  String get checklistTplHealth;

  /// No description provided for @checklistTplElectronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get checklistTplElectronics;

  /// No description provided for @checklistTplEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get checklistTplEmpty;

  /// No description provided for @checklistCatClothes.
  ///
  /// In en, this message translates to:
  /// **'Clothes'**
  String get checklistCatClothes;

  /// No description provided for @checklistCatBathroom.
  ///
  /// In en, this message translates to:
  /// **'Bathroom'**
  String get checklistCatBathroom;

  /// No description provided for @checklistCatAccessories.
  ///
  /// In en, this message translates to:
  /// **'Accessories'**
  String get checklistCatAccessories;

  /// No description provided for @checklistCatDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get checklistCatDocuments;

  /// No description provided for @checklistCatTodo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get checklistCatTodo;

  /// No description provided for @checklistCatHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get checklistCatHome;

  /// No description provided for @checklistCatMedicines.
  ///
  /// In en, this message translates to:
  /// **'Medicines'**
  String get checklistCatMedicines;

  /// No description provided for @checklistCatHygiene.
  ///
  /// In en, this message translates to:
  /// **'Hygiene'**
  String get checklistCatHygiene;

  /// No description provided for @checklistCatElectronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get checklistCatElectronics;

  /// No description provided for @checklistCatGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get checklistCatGeneral;

  /// No description provided for @checklistItemsClothes.
  ///
  /// In en, this message translates to:
  /// **'T-shirts|Trousers|Underwear|Socks|Pyjamas|Sweater|Jacket|Comfortable shoes'**
  String get checklistItemsClothes;

  /// No description provided for @checklistItemsBathroom.
  ///
  /// In en, this message translates to:
  /// **'Toothbrush and toothpaste|Deodorant|Shampoo|Sunscreen|Comb'**
  String get checklistItemsBathroom;

  /// No description provided for @checklistItemsAccessories.
  ///
  /// In en, this message translates to:
  /// **'Sunglasses|Water bottle|Day backpack|Umbrella'**
  String get checklistItemsAccessories;

  /// No description provided for @checklistItemsDocuments.
  ///
  /// In en, this message translates to:
  /// **'ID card or passport|Driving licence|Health card|Tickets|Bookings|Travel insurance|Payment cards|Cash'**
  String get checklistItemsDocuments;

  /// No description provided for @checklistItemsBeforeTrip.
  ///
  /// In en, this message translates to:
  /// **'Online check-in|Check document expiry dates|Tell the bank|Download maps|Change some currency|Pack the suitcase|Save the bookings'**
  String get checklistItemsBeforeTrip;

  /// No description provided for @checklistItemsLeavingHome.
  ///
  /// In en, this message translates to:
  /// **'Turn off the gas|Switch off the lights|Unplug devices|Close the windows|Take out the rubbish|Water the plants|Lock the door'**
  String get checklistItemsLeavingHome;

  /// No description provided for @checklistItemsMedicines.
  ///
  /// In en, this message translates to:
  /// **'Usual medicines|Painkiller|Plasters|Disinfectant|Antihistamine'**
  String get checklistItemsMedicines;

  /// No description provided for @checklistItemsHygiene.
  ///
  /// In en, this message translates to:
  /// **'Hand sanitiser|Tissues|Sanitary pads'**
  String get checklistItemsHygiene;

  /// No description provided for @checklistItemsElectronics.
  ///
  /// In en, this message translates to:
  /// **'Phone charger|Power bank|Plug adapter|Headphones|Cables|Camera'**
  String get checklistItemsElectronics;

  /// No description provided for @checklistTplAfterTrip.
  ///
  /// In en, this message translates to:
  /// **'After the trip'**
  String get checklistTplAfterTrip;

  /// No description provided for @checklistItemsAfterTrip.
  ///
  /// In en, this message translates to:
  /// **'Download the photos to the trip folder|Settle the accounts|Wash the clothes|Write the memories|Give back what was lent'**
  String get checklistItemsAfterTrip;

  /// No description provided for @checklistTplReturnPacking.
  ///
  /// In en, this message translates to:
  /// **'Return suitcase'**
  String get checklistTplReturnPacking;

  /// No description provided for @checklistPhaseBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get checklistPhaseBefore;

  /// No description provided for @checklistPhaseAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get checklistPhaseAfter;

  /// No description provided for @checklistBeforeColumn.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get checklistBeforeColumn;

  /// No description provided for @checklistReturnColumn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get checklistReturnColumn;

  /// No description provided for @checklistMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 missing} other{{count} missing}}'**
  String checklistMissing(int count);

  /// No description provided for @checklistBoughtTitle.
  ///
  /// In en, this message translates to:
  /// **'Bought on the trip · from Shopping'**
  String get checklistBoughtTitle;

  /// No description provided for @checklistReturnHint.
  ///
  /// In en, this message translates to:
  /// **'On the way back I show you what you had packed (Before column) and add what you bought on the trip.'**
  String get checklistReturnHint;

  /// No description provided for @checklistEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit checklist'**
  String get checklistEditTitle;

  /// No description provided for @checklistTemplate.
  ///
  /// In en, this message translates to:
  /// **'Start from a template'**
  String get checklistTemplate;

  /// No description provided for @checklistBlockList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get checklistBlockList;

  /// No description provided for @checklistPrivate.
  ///
  /// In en, this message translates to:
  /// **'Personal list'**
  String get checklistPrivate;

  /// No description provided for @checklistPrivateHint.
  ///
  /// In en, this message translates to:
  /// **'Only its author can see it.'**
  String get checklistPrivateHint;

  /// No description provided for @checklistPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get checklistPersonal;

  /// No description provided for @checklistDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String checklistDoneOf(int done, int total);

  /// No description provided for @checklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} · {percent}%'**
  String checklistProgress(int done, int total, int percent);

  /// No description provided for @checklistImport.
  ///
  /// In en, this message translates to:
  /// **'Import the packing list'**
  String get checklistImport;

  /// No description provided for @checklistImportText.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Shopping still has 1 item of the old packing list: import it here as a checklist.} other{Shopping still has {count} items of the old packing list: import them here as a checklist.}}'**
  String checklistImportText(int count);

  /// No description provided for @checklistImported.
  ///
  /// In en, this message translates to:
  /// **'Packing list imported into the checklists.'**
  String get checklistImported;

  /// No description provided for @checklistQuantityHint.
  ///
  /// In en, this message translates to:
  /// **'no.'**
  String get checklistQuantityHint;

  /// No description provided for @checklistDeleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete the item?'**
  String get checklistDeleteEntry;

  /// No description provided for @checklistEntry.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get checklistEntry;

  /// No description provided for @checklistAssignee.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get checklistAssignee;

  /// No description provided for @checklistAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get checklistAddEntry;

  /// No description provided for @checklistAddCategory.
  ///
  /// In en, this message translates to:
  /// **'Add a category'**
  String get checklistAddCategory;

  /// No description provided for @checklistTodo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get checklistTodo;

  /// No description provided for @checklistDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get checklistDone;

  /// No description provided for @checklistReset.
  ///
  /// In en, this message translates to:
  /// **'Clear the ticks'**
  String get checklistReset;

  /// No description provided for @checklistDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate the list'**
  String get checklistDuplicate;

  /// No description provided for @checklistDuplicated.
  ///
  /// In en, this message translates to:
  /// **'List duplicated.'**
  String get checklistDuplicated;

  /// No description provided for @checklistCopyOf.
  ///
  /// In en, this message translates to:
  /// **'{title} (copy)'**
  String checklistCopyOf(String title);

  /// No description provided for @checklistPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get checklistPrint;

  /// No description provided for @checklistExport.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get checklistExport;

  /// No description provided for @checklistCsvColumns.
  ///
  /// In en, this message translates to:
  /// **'Category|Item|Quantity|Person|Done'**
  String get checklistCsvColumns;

  /// No description provided for @transportBlockExtras.
  ///
  /// In en, this message translates to:
  /// **'Seats, check-in and rental'**
  String get transportBlockExtras;

  /// No description provided for @transportSeatLetter.
  ///
  /// In en, this message translates to:
  /// **'Letter or coach'**
  String get transportSeatLetter;

  /// No description provided for @transportSeatNumber.
  ///
  /// In en, this message translates to:
  /// **'Seat'**
  String get transportSeatNumber;

  /// No description provided for @transportCheckInHours.
  ///
  /// In en, this message translates to:
  /// **'Online check-in: hours before departure'**
  String get transportCheckInHours;

  /// No description provided for @transportCheckInHoursFlight.
  ///
  /// In en, this message translates to:
  /// **'Online check-in: hours before (empty = 24)'**
  String get transportCheckInHoursFlight;

  /// No description provided for @transportCheckInLink.
  ///
  /// In en, this message translates to:
  /// **'Check-in link'**
  String get transportCheckInLink;

  /// No description provided for @transportAirportMinutes.
  ///
  /// In en, this message translates to:
  /// **'Arrive early: minutes'**
  String get transportAirportMinutes;

  /// No description provided for @transportAirportMinutesFlight.
  ///
  /// In en, this message translates to:
  /// **'Be at the airport: minutes before (empty = 120)'**
  String get transportAirportMinutesFlight;

  /// No description provided for @transportFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel (e.g. full to full)'**
  String get transportFuel;

  /// No description provided for @transportDeductible.
  ///
  /// In en, this message translates to:
  /// **'Deductible'**
  String get transportDeductible;

  /// No description provided for @transportLayover.
  ///
  /// In en, this message translates to:
  /// **'Layover of {duration}'**
  String transportLayover(String duration);

  /// No description provided for @transportLayoverAt.
  ///
  /// In en, this message translates to:
  /// **'Layover of {duration} in {place}'**
  String transportLayoverAt(String duration, String place);

  /// No description provided for @transportCheckInOpensIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in opens in {duration}'**
  String transportCheckInOpensIn(String duration);

  /// No description provided for @transportCheckInOpensOn.
  ///
  /// In en, this message translates to:
  /// **'Check-in open from {date}'**
  String transportCheckInOpensOn(String date);

  /// No description provided for @transportCheckInOpen.
  ///
  /// In en, this message translates to:
  /// **'Online check-in open'**
  String get transportCheckInOpen;

  /// No description provided for @transportAirportBy.
  ///
  /// In en, this message translates to:
  /// **'Be at the airport by {time}'**
  String transportAirportBy(String time);

  /// No description provided for @transportFuelValue.
  ///
  /// In en, this message translates to:
  /// **'Fuel: {value}'**
  String transportFuelValue(String value);

  /// No description provided for @transportDeductibleValue.
  ///
  /// In en, this message translates to:
  /// **'Deductible: {value}'**
  String transportDeductibleValue(String value);

  /// No description provided for @transportFlightStatus.
  ///
  /// In en, this message translates to:
  /// **'Flight status'**
  String get transportFlightStatus;

  /// No description provided for @transportErrExtras.
  ///
  /// In en, this message translates to:
  /// **'Check seats, check-in hours (0-168) and minutes (0-600).'**
  String get transportErrExtras;

  /// No description provided for @reservationBlockTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get reservationBlockTickets;

  /// No description provided for @reservationBookBy.
  ///
  /// In en, this message translates to:
  /// **'Book by'**
  String get reservationBookBy;

  /// No description provided for @reservationHolder.
  ///
  /// In en, this message translates to:
  /// **'Booking holder'**
  String get reservationHolder;

  /// No description provided for @reservationTickets.
  ///
  /// In en, this message translates to:
  /// **'Number of tickets'**
  String get reservationTickets;

  /// No description provided for @reservationTicketCode.
  ///
  /// In en, this message translates to:
  /// **'Ticket code'**
  String get reservationTicketCode;

  /// No description provided for @reservationTicketCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Text or code of the ticket: it is shown as a QR code. No file is uploaded.'**
  String get reservationTicketCodeHint;

  /// No description provided for @reservationShowTicket.
  ///
  /// In en, this message translates to:
  /// **'Show ticket'**
  String get reservationShowTicket;

  /// No description provided for @reservationBookByValue.
  ///
  /// In en, this message translates to:
  /// **'Book by {date}'**
  String reservationBookByValue(String date);

  /// No description provided for @reservationHolderValue.
  ///
  /// In en, this message translates to:
  /// **'Holder: {name}'**
  String reservationHolderValue(String name);

  /// No description provided for @reservationTicketsValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ticket} other{{count} tickets}}'**
  String reservationTicketsValue(int count);

  /// No description provided for @reservationErrTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets: enter a number from 1 to 99.'**
  String get reservationErrTickets;

  /// No description provided for @staysExpenseCreate.
  ///
  /// In en, this message translates to:
  /// **'Create expense'**
  String get staysExpenseCreate;

  /// No description provided for @staysExpenseLinkExisting.
  ///
  /// In en, this message translates to:
  /// **'Link an existing expense'**
  String get staysExpenseLinkExisting;

  /// No description provided for @staysExpenseLinkedTitle.
  ///
  /// In en, this message translates to:
  /// **'Linked expense: {title}'**
  String staysExpenseLinkedTitle(String title);

  /// No description provided for @staysExpenseView.
  ///
  /// In en, this message translates to:
  /// **'View expense'**
  String get staysExpenseView;

  /// No description provided for @staysExpenseNotVisible.
  ///
  /// In en, this message translates to:
  /// **'Linked expense (not visible to you or deleted).'**
  String get staysExpenseNotVisible;

  /// No description provided for @staysExpenseLinked.
  ///
  /// In en, this message translates to:
  /// **'Expense linked to the accommodation.'**
  String get staysExpenseLinked;

  /// No description provided for @staysExpenseLinkError.
  ///
  /// In en, this message translates to:
  /// **'The expense was created but not linked to the accommodation. Use \"Link an existing expense\" to link it.'**
  String get staysExpenseLinkError;

  /// No description provided for @staysExpensePickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a shared expense'**
  String get staysExpensePickTitle;

  /// No description provided for @staysExpensePickEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shared expense available.'**
  String get staysExpensePickEmpty;

  /// No description provided for @staysExpenseLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the expenses.'**
  String get staysExpenseLoadError;

  /// No description provided for @createTripDatesV2.
  ///
  /// In en, this message translates to:
  /// **'Trip dates'**
  String get createTripDatesV2;

  /// No description provided for @createTripDatesPickV2.
  ///
  /// In en, this message translates to:
  /// **'Choose departure and return'**
  String get createTripDatesPickV2;

  /// No description provided for @createTripMissingName.
  ///
  /// In en, this message translates to:
  /// **'The trip name is missing.'**
  String get createTripMissingName;

  /// No description provided for @createTripMissingDates.
  ///
  /// In en, this message translates to:
  /// **'Departure and return dates are missing.'**
  String get createTripMissingDates;

  /// No description provided for @createTripMissingDestination.
  ///
  /// In en, this message translates to:
  /// **'The destination is missing.'**
  String get createTripMissingDestination;

  /// No description provided for @createTripMissingCurrency.
  ///
  /// In en, this message translates to:
  /// **'The currency is missing.'**
  String get createTripMissingCurrency;

  /// No description provided for @createTripSearchPlace.
  ///
  /// In en, this message translates to:
  /// **'Search a city or a country'**
  String get createTripSearchPlace;

  /// No description provided for @createTripManualHikari.
  ///
  /// In en, this message translates to:
  /// **'Google is not answering right now. Write the destination by hand: the trip is created all the same.'**
  String get createTripManualHikari;

  /// No description provided for @createTripManualField.
  ///
  /// In en, this message translates to:
  /// **'Write the destination by hand'**
  String get createTripManualField;

  /// No description provided for @createTripManualUse.
  ///
  /// In en, this message translates to:
  /// **'Use this destination'**
  String get createTripManualUse;

  /// No description provided for @createTripManualOpen.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find it? Write it by hand'**
  String get createTripManualOpen;

  /// No description provided for @createTripChangePlace.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get createTripChangePlace;

  /// No description provided for @createTripReadyHikari.
  ///
  /// In en, this message translates to:
  /// **'The trip is ready! From here you can invite your companions or add the first stay.'**
  String get createTripReadyHikari;

  /// No description provided for @pasteHintShortV2.
  ///
  /// In en, this message translates to:
  /// **'From the email: dates, times and codes'**
  String get pasteHintShortV2;

  /// No description provided for @createTripStorageSectionV2.
  ///
  /// In en, this message translates to:
  /// **'Trip archive'**
  String get createTripStorageSectionV2;

  /// No description provided for @createTripStorageSubtitleV2.
  ///
  /// In en, this message translates to:
  /// **'For now you can connect Google Drive.'**
  String get createTripStorageSubtitleV2;

  /// No description provided for @mapProblemHikariV2.
  ///
  /// In en, this message translates to:
  /// **'The map does not open right now. The rest of the trip works and Directions still opens Google Maps.'**
  String get mapProblemHikariV2;

  /// No description provided for @auditFieldZoneV2.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get auditFieldZoneV2;

  /// No description provided for @auditFieldQuantityV2.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get auditFieldQuantityV2;

  /// No description provided for @auditFieldCategoryV2.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get auditFieldCategoryV2;

  /// No description provided for @auditFieldPlaceV2.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get auditFieldPlaceV2;

  /// No description provided for @auditFieldPhoneV2.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get auditFieldPhoneV2;

  /// No description provided for @auditFieldLinkV2.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get auditFieldLinkV2;

  /// No description provided for @auditFieldDescriptionV2.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get auditFieldDescriptionV2;

  /// No description provided for @auditFieldDayV2.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get auditFieldDayV2;

  /// No description provided for @auditFieldRatingV2.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get auditFieldRatingV2;

  /// No description provided for @auditFieldNumberV2.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get auditFieldNumberV2;

  /// No description provided for @sectionsExpenseLinkedShort.
  ///
  /// In en, this message translates to:
  /// **'Linked expense'**
  String get sectionsExpenseLinkedShort;

  /// No description provided for @itineraryOutsideTripDates.
  ///
  /// In en, this message translates to:
  /// **'Outside the trip dates'**
  String get itineraryOutsideTripDates;

  /// No description provided for @transportCheckInOpensOnV2.
  ///
  /// In en, this message translates to:
  /// **'Check-in opens on {date}'**
  String transportCheckInOpensOnV2(String date);

  /// No description provided for @auditFieldPaidByV2.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get auditFieldPaidByV2;

  /// No description provided for @auditFieldAssignedV2.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get auditFieldAssignedV2;

  /// No description provided for @auditNobodyV2.
  ///
  /// In en, this message translates to:
  /// **'nobody'**
  String get auditNobodyV2;

  /// No description provided for @auditBoughtV2.
  ///
  /// In en, this message translates to:
  /// **'Marked as bought'**
  String get auditBoughtV2;

  /// No description provided for @auditNotBoughtV2.
  ///
  /// In en, this message translates to:
  /// **'Unmarked as bought'**
  String get auditNotBoughtV2;

  /// No description provided for @auditDoneV2.
  ///
  /// In en, this message translates to:
  /// **'Marked as done'**
  String get auditDoneV2;

  /// No description provided for @auditNotDoneV2.
  ///
  /// In en, this message translates to:
  /// **'Unmarked as done'**
  String get auditNotDoneV2;

  /// No description provided for @auditVisitedV2.
  ///
  /// In en, this message translates to:
  /// **'Marked as visited'**
  String get auditVisitedV2;

  /// No description provided for @auditNotVisitedV2.
  ///
  /// In en, this message translates to:
  /// **'Unmarked as visited'**
  String get auditNotVisitedV2;

  /// No description provided for @auditChangedV2.
  ///
  /// In en, this message translates to:
  /// **'changed'**
  String get auditChangedV2;

  /// No description provided for @auditRemovedV2.
  ///
  /// In en, this message translates to:
  /// **'removed'**
  String get auditRemovedV2;

  /// No description provided for @auditChangeSetV2.
  ///
  /// In en, this message translates to:
  /// **'{field}: {value}'**
  String auditChangeSetV2(String field, String value);

  /// No description provided for @auditChangeFromToV2.
  ///
  /// In en, this message translates to:
  /// **'{field}: from {before} to {after}'**
  String auditChangeFromToV2(String field, String before, String after);

  /// No description provided for @auditRevertedV2.
  ///
  /// In en, this message translates to:
  /// **'Changed and put back right away.'**
  String get auditRevertedV2;

  /// No description provided for @auditOtherDetailsV2.
  ///
  /// In en, this message translates to:
  /// **'Other details changed.'**
  String get auditOtherDetailsV2;

  /// No description provided for @auditKindV2.
  ///
  /// In en, this message translates to:
  /// **'{section, select, transports{the transport} reservations{the booking} restaurants{the restaurant} savedPlaces{the place} notes{the note} shoppingItems{the purchase} checklists{the checklist} memories{the memory} itinerary{the stop} other{the item}}'**
  String auditKindV2(String section);

  /// No description provided for @auditSentenceV2.
  ///
  /// In en, this message translates to:
  /// **'{action, select, create{{name} added {kind} “{item}”} delete{{name} deleted {kind} “{item}”} other{{name} changed {kind} “{item}”}}'**
  String auditSentenceV2(String action, String name, String kind, String item);

  /// No description provided for @auditIntroV2.
  ///
  /// In en, this message translates to:
  /// **'Private notes and checklists never appear.'**
  String get auditIntroV2;

  /// No description provided for @staysStepDatesV2.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get staysStepDatesV2;

  /// No description provided for @staysStepTypeV2.
  ///
  /// In en, this message translates to:
  /// **'Type and status'**
  String get staysStepTypeV2;

  /// No description provided for @staysMissingPlaceV2.
  ///
  /// In en, this message translates to:
  /// **'The name of the stay is missing.'**
  String get staysMissingPlaceV2;

  /// No description provided for @staysStepsHikariV2.
  ///
  /// In en, this message translates to:
  /// **'Search the place on Google or just write its name: add the rest whenever you like.'**
  String get staysStepsHikariV2;

  /// No description provided for @staysArriveV2.
  ///
  /// In en, this message translates to:
  /// **'Arrival'**
  String get staysArriveV2;

  /// No description provided for @staysLeaveV2.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get staysLeaveV2;

  /// No description provided for @staysTimeAddV2.
  ///
  /// In en, this message translates to:
  /// **'Add the time'**
  String get staysTimeAddV2;

  /// No description provided for @noteEmptyAutoV2.
  ///
  /// In en, this message translates to:
  /// **'Above are the ready-made notes of the trip. The notes you write appear here.'**
  String get noteEmptyAutoV2;

  /// No description provided for @speseEvenGroupV2.
  ///
  /// In en, this message translates to:
  /// **'You are all square with each other'**
  String get speseEvenGroupV2;

  /// No description provided for @b6OutstandingSuppliersV2.
  ///
  /// In en, this message translates to:
  /// **'Still to pay to suppliers'**
  String get b6OutstandingSuppliersV2;

  /// No description provided for @sectionsSummaryShoppingV2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 thing} other{{count} things}} · {other} bought'**
  String sectionsSummaryShoppingV2(int count, int other);

  /// No description provided for @sectionsSummaryBucketH.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 idea} other{{count} ideas}} · {members, plural, =1{1 traveller} other{{members} travellers}}'**
  String sectionsSummaryBucketH(int count, int members);

  /// No description provided for @sectionsBookedThroughH.
  ///
  /// In en, this message translates to:
  /// **'Through {name}'**
  String sectionsBookedThroughH(String name);

  /// No description provided for @tripCoverEndedJ.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get tripCoverEndedJ;

  /// No description provided for @mapEmptyHikariJ.
  ///
  /// In en, this message translates to:
  /// **'There are no places on the map yet. Add a stay, a restaurant or a place to see and it shows up here.'**
  String get mapEmptyHikariJ;

  /// No description provided for @transportZoneAheadK.
  ///
  /// In en, this message translates to:
  /// **'{value} ahead'**
  String transportZoneAheadK(String value);

  /// No description provided for @transportZoneBehindK.
  ///
  /// In en, this message translates to:
  /// **'{value} behind'**
  String transportZoneBehindK(String value);

  /// No description provided for @transportZoneHoursK.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{1 hour} other{{hours} hours}}'**
  String transportZoneHoursK(int hours);

  /// No description provided for @itineraryFieldTimeK.
  ///
  /// In en, this message translates to:
  /// **'Time (optional)'**
  String get itineraryFieldTimeK;

  /// No description provided for @itineraryFieldEndTimeK.
  ///
  /// In en, this message translates to:
  /// **'End (optional)'**
  String get itineraryFieldEndTimeK;

  /// No description provided for @itineraryDayNumberK2.
  ///
  /// In en, this message translates to:
  /// **'Day {number}'**
  String itineraryDayNumberK2(int number);

  /// No description provided for @itineraryMapDayCountK2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no stops} =1{1 stop} other{{count} stops}}'**
  String itineraryMapDayCountK2(int count);

  /// No description provided for @speseOutsideDatesA.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 expense is outside the trip dates: it still counts in the totals.} other{{count} expenses are outside the trip dates: they still count in the totals.}}'**
  String speseOutsideDatesA(int count);

  /// No description provided for @tripDatesOutsideA.
  ///
  /// In en, this message translates to:
  /// **'With the new dates {what} stay outside. Nothing is lost: you can move them whenever you like.'**
  String tripDatesOutsideA(String what);

  /// No description provided for @tripDatesOutsideStopsA.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stop} other{{count} stops}}'**
  String tripDatesOutsideStopsA(int count);

  /// No description provided for @tripDatesOutsideExpensesA.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 expense} other{{count} expenses}}'**
  String tripDatesOutsideExpensesA(int count);

  /// No description provided for @tripDatesOutsideAndA.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b}'**
  String tripDatesOutsideAndA(String a, String b);

  /// No description provided for @tripDatesOutsideTitleA.
  ///
  /// In en, this message translates to:
  /// **'Something stays outside the dates'**
  String get tripDatesOutsideTitleA;

  /// No description provided for @tripDatesOutsideSaveA.
  ///
  /// In en, this message translates to:
  /// **'Save the dates'**
  String get tripDatesOutsideSaveA;

  /// No description provided for @tripNotFoundTitleB.
  ///
  /// In en, this message translates to:
  /// **'This trip no longer exists'**
  String get tripNotFoundTitleB;

  /// No description provided for @tripNotFoundBodyB.
  ///
  /// In en, this message translates to:
  /// **'It may have been deleted, or you are no longer part of the group.'**
  String get tripNotFoundBodyB;

  /// No description provided for @tripNotFoundBackB.
  ///
  /// In en, this message translates to:
  /// **'Back to trips'**
  String get tripNotFoundBackB;

  /// No description provided for @mapEmptyAddC.
  ///
  /// In en, this message translates to:
  /// **'Add a place'**
  String get mapEmptyAddC;

  /// No description provided for @tripHomeBucketIdeasG.
  ///
  /// In en, this message translates to:
  /// **'saved ideas'**
  String get tripHomeBucketIdeasG;

  /// No description provided for @itineraryPartStopG.
  ///
  /// In en, this message translates to:
  /// **'Stopover: {place}'**
  String itineraryPartStopG(String place);

  /// No description provided for @itineraryEmptyDaysShortG.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day still free} other{{count} days still free}}'**
  String itineraryEmptyDaysShortG(int count);

  /// No description provided for @tripsEmptyGroupG.
  ///
  /// In en, this message translates to:
  /// **'No trips in this group.'**
  String get tripsEmptyGroupG;

  /// No description provided for @tripsEmptyGroupAllG.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get tripsEmptyGroupAllG;

  /// No description provided for @mapZoomInL.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mapZoomInL;

  /// No description provided for @mapZoomOutL.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mapZoomOutL;

  /// No description provided for @sectionsLinkNthL.
  ///
  /// In en, this message translates to:
  /// **'{n, select, 1{first link} 2{second link} 3{third link} 4{fourth link} other{another link}}'**
  String sectionsLinkNthL(String n);

  /// No description provided for @tripRolesTitle.
  ///
  /// In en, this message translates to:
  /// **'Roles and permissions'**
  String get tripRolesTitle;

  /// No description provided for @tripRolesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What everyone can do in the trip'**
  String get tripRolesSubtitle;

  /// No description provided for @tripRolesOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Organiser'**
  String get tripRolesOrganizer;

  /// No description provided for @tripRolesEditor.
  ///
  /// In en, this message translates to:
  /// **'Can edit'**
  String get tripRolesEditor;

  /// No description provided for @tripRolesViewer.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get tripRolesViewer;

  /// No description provided for @tripRolesOneOrganizer.
  ///
  /// In en, this message translates to:
  /// **'A trip always has one organiser. They can pass the role to someone else before leaving.'**
  String get tripRolesOneOrganizer;

  /// No description provided for @tripRolesActView.
  ///
  /// In en, this message translates to:
  /// **'See the whole trip'**
  String get tripRolesActView;

  /// No description provided for @tripRolesActAddEdit.
  ///
  /// In en, this message translates to:
  /// **'Add and edit items'**
  String get tripRolesActAddEdit;

  /// No description provided for @tripRolesActDeleteOwn.
  ///
  /// In en, this message translates to:
  /// **'Delete own items'**
  String get tripRolesActDeleteOwn;

  /// No description provided for @tripRolesActDeleteOthers.
  ///
  /// In en, this message translates to:
  /// **'Delete items of others'**
  String get tripRolesActDeleteOthers;

  /// No description provided for @tripRolesActAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expenses'**
  String get tripRolesActAddExpense;

  /// No description provided for @tripRolesActDecide.
  ///
  /// In en, this message translates to:
  /// **'Decide changes to expenses'**
  String get tripRolesActDecide;

  /// No description provided for @tripRolesActInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite people'**
  String get tripRolesActInvite;

  /// No description provided for @tripRolesActRoles.
  ///
  /// In en, this message translates to:
  /// **'Change roles'**
  String get tripRolesActRoles;

  /// No description provided for @tripRolesActSettings.
  ///
  /// In en, this message translates to:
  /// **'Trip settings'**
  String get tripRolesActSettings;

  /// No description provided for @tripRolesActClose.
  ///
  /// In en, this message translates to:
  /// **'Close or delete the trip'**
  String get tripRolesActClose;

  /// No description provided for @tripRolesActExport.
  ///
  /// In en, this message translates to:
  /// **'Export the report'**
  String get tripRolesActExport;

  /// No description provided for @tripRolesYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get tripRolesYes;

  /// No description provided for @tripRolesNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get tripRolesNo;

  /// No description provided for @tripRolesOpen.
  ///
  /// In en, this message translates to:
  /// **'Roles and permissions'**
  String get tripRolesOpen;

  /// No description provided for @tripRolesChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Role of {name}'**
  String tripRolesChooseTitle(String name);

  /// No description provided for @tripRolesChanged.
  ///
  /// In en, this message translates to:
  /// **'Role changed.'**
  String get tripRolesChanged;

  /// No description provided for @tripRolesPass.
  ///
  /// In en, this message translates to:
  /// **'Pass the organiser role'**
  String get tripRolesPass;

  /// No description provided for @tripRolesPassConfirm.
  ///
  /// In en, this message translates to:
  /// **'{name} will become the organiser and you will be able to edit. Continue?'**
  String tripRolesPassConfirm(String name);

  /// No description provided for @tripRolesPassed.
  ///
  /// In en, this message translates to:
  /// **'The organiser is now {name}.'**
  String tripRolesPassed(String name);

  /// No description provided for @tripRolesError.
  ///
  /// In en, this message translates to:
  /// **'The role could not be changed. Try again.'**
  String get tripRolesError;

  /// No description provided for @driveUploadAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a file (photo or PDF)'**
  String get driveUploadAdd;

  /// No description provided for @driveUploadBusy.
  ///
  /// In en, this message translates to:
  /// **'Uploading to Drive…'**
  String get driveUploadBusy;

  /// No description provided for @driveUploadDone.
  ///
  /// In en, this message translates to:
  /// **'File uploaded to the trip Drive folder.'**
  String get driveUploadDone;

  /// No description provided for @driveUploadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload failed'**
  String get driveUploadFailedTitle;

  /// No description provided for @driveUploadFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The file did not reach Drive. You can try again, or paste the file link by hand: everything else is saved anyway.'**
  String get driveUploadFailedBody;

  /// No description provided for @driveUploadRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get driveUploadRetry;

  /// No description provided for @driveUploadPasteLink.
  ///
  /// In en, this message translates to:
  /// **'Paste a link'**
  String get driveUploadPasteLink;

  /// No description provided for @driveUploadLinkOnce.
  ///
  /// In en, this message translates to:
  /// **'Link the folder once: in Settings › Drive folder choose the folder with Google Drive. From then on files upload from here; for now paste the link.'**
  String get driveUploadLinkOnce;

  /// No description provided for @driveUploadKeepsFiles.
  ///
  /// In en, this message translates to:
  /// **'Files you uploaded to the Drive folder stay there: the app does not delete them.'**
  String get driveUploadKeepsFiles;

  /// No description provided for @readableLinksOpen.
  ///
  /// In en, this message translates to:
  /// **'Invites and links'**
  String get readableLinksOpen;

  /// No description provided for @readableLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invite link and read-only link'**
  String get readableLinksSubtitle;

  /// No description provided for @readableLinksInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite link'**
  String get readableLinksInviteTitle;

  /// No description provided for @readableLinksInviteHint.
  ///
  /// In en, this message translates to:
  /// **'Whoever opens the link asks to join. You decide whether to approve.'**
  String get readableLinksInviteHint;

  /// No description provided for @readableLinksCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get readableLinksCopy;

  /// No description provided for @readableLinksCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied.'**
  String get readableLinksCopied;

  /// No description provided for @readableLinksApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get readableLinksApprove;

  /// No description provided for @readableLinksReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get readableLinksReject;

  /// No description provided for @readableLinksViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Read-only link'**
  String get readableLinksViewTitle;

  /// No description provided for @readableLinksViewHint.
  ///
  /// In en, this message translates to:
  /// **'Opens without an account. Expenses and notes are never in it.'**
  String get readableLinksViewHint;

  /// No description provided for @readableLinksPartItinerary.
  ///
  /// In en, this message translates to:
  /// **'Itinerary'**
  String get readableLinksPartItinerary;

  /// No description provided for @readableLinksPartStays.
  ///
  /// In en, this message translates to:
  /// **'Stays and transport'**
  String get readableLinksPartStays;

  /// No description provided for @readableLinksPartBucket.
  ///
  /// In en, this message translates to:
  /// **'Bucket list'**
  String get readableLinksPartBucket;

  /// No description provided for @readableLinksPartCodes.
  ///
  /// In en, this message translates to:
  /// **'Booking codes'**
  String get readableLinksPartCodes;

  /// No description provided for @readableLinksCreateView.
  ///
  /// In en, this message translates to:
  /// **'Create the link'**
  String get readableLinksCreateView;

  /// No description provided for @readableLinksNewView.
  ///
  /// In en, this message translates to:
  /// **'New link with these parts'**
  String get readableLinksNewView;

  /// No description provided for @readableLinksDisable.
  ///
  /// In en, this message translates to:
  /// **'Turn off link'**
  String get readableLinksDisable;

  /// No description provided for @readableLinksOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off the link?'**
  String get readableLinksOffTitle;

  /// No description provided for @readableLinksOffBody.
  ///
  /// In en, this message translates to:
  /// **'People with this link will not be able to use it any more.'**
  String get readableLinksOffBody;

  /// No description provided for @readableLinksError.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Try again.'**
  String get readableLinksError;

  /// No description provided for @readableInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip invite'**
  String get readableInviteTitle;

  /// No description provided for @readableInviteBody.
  ///
  /// In en, this message translates to:
  /// **'Ask to join: the organiser gets the request and approves you.'**
  String get readableInviteBody;

  /// No description provided for @readableInviteAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask to join'**
  String get readableInviteAsk;

  /// No description provided for @readableInviteLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in to ask to join'**
  String get readableInviteLogin;

  /// No description provided for @readableInviteSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent for “{name}”. When the organiser approves you, the trip shows up among yours.'**
  String readableInviteSent(String name);

  /// No description provided for @readableInviteNotFound.
  ///
  /// In en, this message translates to:
  /// **'This invite does not exist or is no longer active.'**
  String get readableInviteNotFound;

  /// No description provided for @readableInviteAlready.
  ///
  /// In en, this message translates to:
  /// **'You are already in this trip.'**
  String get readableInviteAlready;

  /// No description provided for @readableInviteTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in an hour.'**
  String get readableInviteTooMany;

  /// No description provided for @tripViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Read-only trip'**
  String get tripViewTitle;

  /// No description provided for @tripViewNotFound.
  ///
  /// In en, this message translates to:
  /// **'This link does not exist or was turned off.'**
  String get tripViewNotFound;

  /// No description provided for @tripViewEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show.'**
  String get tripViewEmpty;

  /// No description provided for @tripSettingsDrive.
  ///
  /// In en, this message translates to:
  /// **'Drive folder'**
  String get tripSettingsDrive;

  /// No description provided for @tripSettingsDriveShort.
  ///
  /// In en, this message translates to:
  /// **'Open, link or change the trip folder'**
  String get tripSettingsDriveShort;

  /// No description provided for @exportPartBucket.
  ///
  /// In en, this message translates to:
  /// **'Things to do, with the city'**
  String get exportPartBucket;

  /// No description provided for @exportPartChecklists.
  ///
  /// In en, this message translates to:
  /// **'Shared lists, with the items already done'**
  String get exportPartChecklists;

  /// No description provided for @exportPartNotes.
  ///
  /// In en, this message translates to:
  /// **'Shared notes (not the private ones)'**
  String get exportPartNotes;

  /// No description provided for @exportPdfBucketTitle.
  ///
  /// In en, this message translates to:
  /// **'Bucket list'**
  String get exportPdfBucketTitle;

  /// No description provided for @noteAutoTaxiJapanese.
  ///
  /// In en, this message translates to:
  /// **'この住所までお願いします。\n(Kono jūsho made onegaishimasu: please take me to this address)'**
  String get noteAutoTaxiJapanese;

  /// No description provided for @noteAutoPhrasesJpTitle.
  ///
  /// In en, this message translates to:
  /// **'Useful Japanese phrases'**
  String get noteAutoPhrasesJpTitle;

  /// No description provided for @noteAutoPhrasesJpBody.
  ///
  /// In en, this message translates to:
  /// **'こんにちは (Konnichiwa): Hello, good afternoon\nありがとうございます (Arigatō gozaimasu): Thank you\nすみません (Sumimasen): Excuse me / Sorry\nいくらですか？ (Ikura desu ka?): How much is it?\nトイレはどこですか？ (Toire wa doko desu ka?): Where is the toilet?\nお会計お願いします (Okaikei onegaishimasu): The bill, please\n英語のメニューはありますか？ (Eigo no menyū wa arimasu ka?): Do you have an English menu?\n助けてください！ (Tasukete kudasai!): Help!'**
  String get noteAutoPhrasesJpBody;

  /// No description provided for @noteAutoPhrasesJpSource.
  ///
  /// In en, this message translates to:
  /// **'Shown on trips to Japan · written by hand'**
  String get noteAutoPhrasesJpSource;

  /// No description provided for @checklistEmpty210.
  ///
  /// In en, this message translates to:
  /// **'No checklists yet: tap + and pick a ready template, like Packing.'**
  String get checklistEmpty210;

  /// No description provided for @bucketAdd210.
  ///
  /// In en, this message translates to:
  /// **'Add idea'**
  String get bucketAdd210;

  /// No description provided for @transportAirportBy210.
  ///
  /// In en, this message translates to:
  /// **'Be at the airport by {time}'**
  String transportAirportBy210(String time);

  /// No description provided for @sectionsSummaryShopping210.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}} · {other} bought'**
  String sectionsSummaryShopping210(int count, int other);

  /// No description provided for @itineraryBlockWhatQ.
  ///
  /// In en, this message translates to:
  /// **'What are you doing?'**
  String get itineraryBlockWhatQ;

  /// No description provided for @itineraryBlockWhenQ.
  ///
  /// In en, this message translates to:
  /// **'When?'**
  String get itineraryBlockWhenQ;

  /// No description provided for @itineraryBlockWhereQ.
  ///
  /// In en, this message translates to:
  /// **'Where?'**
  String get itineraryBlockWhereQ;

  /// No description provided for @sectionsBlockCostQ.
  ///
  /// In en, this message translates to:
  /// **'Roughly how much?'**
  String get sectionsBlockCostQ;

  /// No description provided for @sectionsBlockStatusQ.
  ///
  /// In en, this message translates to:
  /// **'Where are you at?'**
  String get sectionsBlockStatusQ;

  /// No description provided for @transportBlockTypeQ.
  ///
  /// In en, this message translates to:
  /// **'How are you travelling?'**
  String get transportBlockTypeQ;

  /// No description provided for @transportBlockRouteQ.
  ///
  /// In en, this message translates to:
  /// **'From where to where?'**
  String get transportBlockRouteQ;

  /// No description provided for @transportBlockTimesQ.
  ///
  /// In en, this message translates to:
  /// **'When do you leave and arrive?'**
  String get transportBlockTimesQ;

  /// No description provided for @transportBlockServiceQ.
  ///
  /// In en, this message translates to:
  /// **'Who are you travelling with?'**
  String get transportBlockServiceQ;

  /// No description provided for @transportBlockBookingQ.
  ///
  /// In en, this message translates to:
  /// **'Already booked?'**
  String get transportBlockBookingQ;

  /// No description provided for @reservationBlockMainQ.
  ///
  /// In en, this message translates to:
  /// **'What did you book?'**
  String get reservationBlockMainQ;

  /// No description provided for @reservationBlockWhenWhereQ.
  ///
  /// In en, this message translates to:
  /// **'When and where?'**
  String get reservationBlockWhenWhereQ;

  /// No description provided for @reservationBlockBookingQ.
  ///
  /// In en, this message translates to:
  /// **'Who is coming, and with which code?'**
  String get reservationBlockBookingQ;

  /// No description provided for @restaurantBlockPlaceQ.
  ///
  /// In en, this message translates to:
  /// **'Find the restaurant'**
  String get restaurantBlockPlaceQ;

  /// No description provided for @restaurantBlockKindQ.
  ///
  /// In en, this message translates to:
  /// **'What kind of place?'**
  String get restaurantBlockKindQ;

  /// No description provided for @restaurantBlockReservationQ.
  ///
  /// In en, this message translates to:
  /// **'Already booked?'**
  String get restaurantBlockReservationQ;

  /// No description provided for @savedPlaceBlockPlaceQ.
  ///
  /// In en, this message translates to:
  /// **'Find the place'**
  String get savedPlaceBlockPlaceQ;

  /// No description provided for @savedPlaceBlockCategoryQ.
  ///
  /// In en, this message translates to:
  /// **'What kind of place?'**
  String get savedPlaceBlockCategoryQ;

  /// No description provided for @savedPlaceBlockVisitQ.
  ///
  /// In en, this message translates to:
  /// **'When are you going?'**
  String get savedPlaceBlockVisitQ;

  /// No description provided for @shoppingBlockItemQ.
  ///
  /// In en, this message translates to:
  /// **'What are you buying, and for whom?'**
  String get shoppingBlockItemQ;

  /// No description provided for @packingBlockItemQ.
  ///
  /// In en, this message translates to:
  /// **'What are you bringing?'**
  String get packingBlockItemQ;

  /// No description provided for @memoryBlockKindQ.
  ///
  /// In en, this message translates to:
  /// **'What kind of memory?'**
  String get memoryBlockKindQ;

  /// No description provided for @noteBlockTextQ.
  ///
  /// In en, this message translates to:
  /// **'What do you want to write?'**
  String get noteBlockTextQ;

  /// No description provided for @checklistBlockListQ.
  ///
  /// In en, this message translates to:
  /// **'Which list?'**
  String get checklistBlockListQ;

  /// No description provided for @readableLinksWhatShows.
  ///
  /// In en, this message translates to:
  /// **'What is shown'**
  String get readableLinksWhatShows;

  /// No description provided for @budgetReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get budgetReceiptTitle;

  /// No description provided for @budgetReceiptNote.
  ///
  /// In en, this message translates to:
  /// **'The receipt does not change the amounts: nobody needs to approve it.'**
  String get budgetReceiptNote;

  /// No description provided for @budgetReceiptSaveLink.
  ///
  /// In en, this message translates to:
  /// **'Save the link'**
  String get budgetReceiptSaveLink;

  /// No description provided for @budgetReceiptOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get budgetReceiptOpen;

  /// No description provided for @budgetReceiptRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get budgetReceiptRemove;

  /// No description provided for @budgetReceiptRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove the receipt?'**
  String get budgetReceiptRemoveTitle;

  /// No description provided for @budgetReceiptRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'The expense does not change. The file stays in the Drive folder: the app only removes the link.'**
  String get budgetReceiptRemoveBody;

  /// No description provided for @budgetReceiptSaved.
  ///
  /// In en, this message translates to:
  /// **'Receipt saved'**
  String get budgetReceiptSaved;

  /// No description provided for @budgetReceiptRemoved.
  ///
  /// In en, this message translates to:
  /// **'Receipt removed'**
  String get budgetReceiptRemoved;

  /// No description provided for @budgetReceiptFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the receipt. Try again.'**
  String get budgetReceiptFailed;

  /// No description provided for @budgetReceiptInvalid.
  ///
  /// In en, this message translates to:
  /// **'The link must start with https://'**
  String get budgetReceiptInvalid;

  /// No description provided for @budgetHistReceiptAdded.
  ///
  /// In en, this message translates to:
  /// **'{actor} added the receipt'**
  String budgetHistReceiptAdded(String actor);

  /// No description provided for @budgetHistReceiptRemoved.
  ///
  /// In en, this message translates to:
  /// **'{actor} removed the receipt'**
  String budgetHistReceiptRemoved(String actor);

  /// No description provided for @drivePickIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the trip folder'**
  String get drivePickIntroTitle;

  /// No description provided for @drivePickIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Only the first time: in Google Drive select “{folder}” and, if you see them, Spese, Ricordi and Prenotazioni. Then the app can put your files there.'**
  String drivePickIntroBody(String folder);

  /// No description provided for @drivePickIntroGo.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get drivePickIntroGo;

  /// No description provided for @drivePickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the trip folder (only the first time)'**
  String get drivePickTitle;

  /// No description provided for @driveWrongFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'That is not the trip folder'**
  String get driveWrongFolderTitle;

  /// No description provided for @driveWrongFolderBody.
  ///
  /// In en, this message translates to:
  /// **'Choose “{folder}”, the folder the organiser shared with you. If you cannot see it, ask them to share it.'**
  String driveWrongFolderBody(String folder);

  /// No description provided for @driveChooseAgain.
  ///
  /// In en, this message translates to:
  /// **'Choose again'**
  String get driveChooseAgain;

  /// No description provided for @driveConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Link the folder (once)'**
  String get driveConnectButton;

  /// No description provided for @driveConnectDone.
  ///
  /// In en, this message translates to:
  /// **'Folder linked: from now on files upload from here.'**
  String get driveConnectDone;

  /// No description provided for @driveConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not link the folder. Try again, or paste a link.'**
  String get driveConnectFailed;

  /// No description provided for @driveShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share the folder'**
  String get driveShareTitle;

  /// No description provided for @driveShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drive opens: tap Share and give the other travellers the Editor role.'**
  String get driveShareSubtitle;

  /// No description provided for @driveShareEmails.
  ///
  /// In en, this message translates to:
  /// **'In Drive, people sharing a folder can see each other’s email. The app does not change permissions by itself and shows no emails.'**
  String get driveShareEmails;

  /// No description provided for @driveShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare the folder. Try again.'**
  String get driveShareFailed;

  /// No description provided for @privacyLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Links, attempts and Drive files'**
  String get privacyLinksTitle;

  /// No description provided for @privacyLinksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What is saved with invites, read-only links and uploaded files.'**
  String get privacyLinksSubtitle;

  /// No description provided for @privacyLinksInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite links, join requests and read-only links'**
  String get privacyLinksInviteTitle;

  /// No description provided for @privacyLinksInvite.
  ///
  /// In en, this message translates to:
  /// **'The organiser of a trip can create an easy-to-read invite link (for example /invito/giappone-2027-volpe-blu). Whoever opens it must sign in with a verified email account and can ask to join. We save the link (trip, who created it, when, whether it is active) and the request (trip, identifier of the person asking, link used, when). The organiser only sees the username of the person asking and decides whether to let them in. The link does not expire: the organiser can regenerate it (the old one stops working) or revoke it.'**
  String get privacyLinksInvite;

  /// No description provided for @privacyLinksView.
  ///
  /// In en, this message translates to:
  /// **'The organiser can also create a read-only link (for example /vedi/giappone-2027-luna-verde-42), which opens without an account. Whoever opens it only sees the trip name, destination and dates and the parts the organiser chose: itinerary, stays and transport, bucket list and, only if the organiser turns them on, booking codes. They never see expenses, notes, checklists, memories, door codes, Wi-Fi, guests, or the names, usernames or emails of the travellers. The organiser can turn the link off at any time.'**
  String get privacyLinksView;

  /// No description provided for @privacyLinksAttemptsTitle.
  ///
  /// In en, this message translates to:
  /// **'Wrong-attempt counter'**
  String get privacyLinksAttemptsTitle;

  /// No description provided for @privacyLinksAttempts.
  ///
  /// In en, this message translates to:
  /// **'To stop someone from guessing links by trying many of them, we count wrong attempts: after 10 attempts in one hour, further attempts are stopped for the rest of the hour. We do not save your identifier or your IP address, only a fingerprint (SHA-256 hash) of one of them, from which the value cannot be recovered, together with the number of attempts and the time of the first one. This data deletes itself: it expires 24 hours after the last wrong attempt and Firestore usually removes it within the following 24 hours.'**
  String get privacyLinksAttempts;

  /// No description provided for @privacyLinksDriveTitle.
  ///
  /// In en, this message translates to:
  /// **'Files uploaded to Google Drive'**
  String get privacyLinksDriveTitle;

  /// No description provided for @privacyLinksDrive.
  ///
  /// In en, this message translates to:
  /// **'When you use \"Add a file\" (for example the receipt of an expense), the file goes from your browser straight to Google Drive, into the trip folder: it does not pass through Amaterasu\'s servers or Firebase. The app only asks Google for permission to see the files and folders it creates or that you choose (drive.file) and saves only the link to the file and the ids of the trip folders. Sharing the folder happens in Google Drive, where participants can see each other\'s emails: the app does not change permissions and shows no emails.'**
  String get privacyLinksDrive;

  /// No description provided for @speseStepWho.
  ///
  /// In en, this message translates to:
  /// **'Who paid?'**
  String get speseStepWho;

  /// No description provided for @speseStepSplit.
  ///
  /// In en, this message translates to:
  /// **'How is it split?'**
  String get speseStepSplit;

  /// No description provided for @speseKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get speseKind;

  /// No description provided for @speseStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get speseStatus;

  /// No description provided for @speseReceiptLink.
  ///
  /// In en, this message translates to:
  /// **'Receipt link'**
  String get speseReceiptLink;

  /// No description provided for @speseReceiptHelp.
  ///
  /// In en, this message translates to:
  /// **'Optional: the link to the file in the trip Drive folder.'**
  String get speseReceiptHelp;

  /// No description provided for @tripPrivacyInviteLinkTap.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}. Tap to create, copy, regenerate or revoke the link.'**
  String tripPrivacyInviteLinkTap(String status);

  /// No description provided for @tripRolesAboutOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Organiser: does everything, including inviting people, changing roles and settings, closing or deleting the trip. There is only one.'**
  String get tripRolesAboutOrganizer;

  /// No description provided for @tripRolesAboutEditor.
  ///
  /// In en, this message translates to:
  /// **'Can edit: sees everything, adds and edits items, deletes their own and adds expenses.'**
  String get tripRolesAboutEditor;

  /// No description provided for @tripRolesAboutViewer.
  ///
  /// In en, this message translates to:
  /// **'Read only: sees the whole trip and can export the report, but changes nothing.'**
  String get tripRolesAboutViewer;

  /// No description provided for @budgetRevisionInfoAlone.
  ///
  /// In en, this message translates to:
  /// **'The change only concerns you: it takes effect when you approve it.'**
  String get budgetRevisionInfoAlone;

  /// No description provided for @bucketStepWhere.
  ///
  /// In en, this message translates to:
  /// **'Where is it?'**
  String get bucketStepWhere;

  /// No description provided for @bucketStepWhat.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get bucketStepWhat;

  /// No description provided for @pageNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'This page does not exist'**
  String get pageNotFoundTitle;

  /// No description provided for @pageNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'The address is wrong or the page has moved. Go back to your trips from here.'**
  String get pageNotFoundBody;

  /// No description provided for @tripDriveFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where the trip files go'**
  String get tripDriveFolderSubtitle;

  /// No description provided for @tripDriveFolderNone.
  ///
  /// In en, this message translates to:
  /// **'No folder chosen'**
  String get tripDriveFolderNone;

  /// No description provided for @tripDriveFolderOk.
  ///
  /// In en, this message translates to:
  /// **'Linked and checked'**
  String get tripDriveFolderOk;

  /// No description provided for @tripDriveFolderChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get tripDriveFolderChecking;

  /// No description provided for @tripDriveFolderUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Linked, not checked yet'**
  String get tripDriveFolderUnchecked;

  /// No description provided for @tripDriveFolderNeedsPermission.
  ///
  /// In en, this message translates to:
  /// **'Google asks for permission again: tap \"Reconnect Google Drive\" and sign in with the account of the folder.'**
  String get tripDriveFolderNeedsPermission;

  /// No description provided for @tripDriveFolderNoAccess.
  ///
  /// In en, this message translates to:
  /// **'This Google account can’t open the folder'**
  String get tripDriveFolderNoAccess;

  /// No description provided for @tripDriveFolderNotFound.
  ///
  /// In en, this message translates to:
  /// **'Folder deleted or not found'**
  String get tripDriveFolderNotFound;

  /// No description provided for @tripDriveFolderNoSpace.
  ///
  /// In en, this message translates to:
  /// **'Google Drive storage is full'**
  String get tripDriveFolderNoSpace;

  /// No description provided for @tripDriveFolderOffline.
  ///
  /// In en, this message translates to:
  /// **'Not checked: no connection'**
  String get tripDriveFolderOffline;

  /// No description provided for @tripDriveFolderError.
  ///
  /// In en, this message translates to:
  /// **'The check failed'**
  String get tripDriveFolderError;

  /// No description provided for @tripDriveFolderUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This folder is not on Google Drive: choose one on Google Drive.'**
  String get tripDriveFolderUnsupported;

  /// No description provided for @tripDriveFolderOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the folder'**
  String get tripDriveFolderOpen;

  /// No description provided for @tripDriveFolderReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Google Drive'**
  String get tripDriveFolderReconnect;

  /// No description provided for @tripDriveFolderChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose with Google Drive'**
  String get tripDriveFolderChoose;

  /// No description provided for @tripDriveFolderCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get tripDriveFolderCheck;

  /// No description provided for @tripDriveFolderCheckHint.
  ///
  /// In en, this message translates to:
  /// **'See whether the folder still opens'**
  String get tripDriveFolderCheckHint;

  /// No description provided for @tripDriveFolderChange.
  ///
  /// In en, this message translates to:
  /// **'Change folder'**
  String get tripDriveFolderChange;

  /// No description provided for @tripDriveFolderChangeHint.
  ///
  /// In en, this message translates to:
  /// **'Pick another one with Google Drive'**
  String get tripDriveFolderChangeHint;

  /// No description provided for @tripDriveFolderChecked.
  ///
  /// In en, this message translates to:
  /// **'Folder checked: all good.'**
  String get tripDriveFolderChecked;

  /// No description provided for @tripDriveFolderReconnected.
  ///
  /// In en, this message translates to:
  /// **'Google Drive reconnected: the folder opens.'**
  String get tripDriveFolderReconnected;

  /// No description provided for @tripDriveFolderReconnectNoAccess.
  ///
  /// In en, this message translates to:
  /// **'Google Drive is connected, but this account can’t open the trip folder.'**
  String get tripDriveFolderReconnectNoAccess;

  /// No description provided for @tripDriveFolderChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change folder?'**
  String get tripDriveFolderChangeTitle;

  /// No description provided for @tripDriveFolderChangeBody.
  ///
  /// In en, this message translates to:
  /// **'We link a new one. The files in the current folder stay where they are: we don’t move or delete them.'**
  String get tripDriveFolderChangeBody;

  /// No description provided for @tripDriveFolderChanged.
  ///
  /// In en, this message translates to:
  /// **'New folder linked.'**
  String get tripDriveFolderChanged;

  /// No description provided for @tripDriveFolderYoursTitle.
  ///
  /// In en, this message translates to:
  /// **'The folder stays yours'**
  String get tripDriveFolderYoursTitle;

  /// No description provided for @tripDriveFolderYoursBody.
  ///
  /// In en, this message translates to:
  /// **'The app keeps only the link: the files stay in your Google Drive and we only see the folder you choose.'**
  String get tripDriveFolderYoursBody;

  /// No description provided for @tripDriveFolderReadOnly.
  ///
  /// In en, this message translates to:
  /// **'You can see the folder, but not change it.'**
  String get tripDriveFolderReadOnly;

  /// No description provided for @tripInviteOldActive.
  ///
  /// In en, this message translates to:
  /// **'An old invite link is still active.'**
  String get tripInviteOldActive;

  /// No description provided for @tripInviteOldOff.
  ///
  /// In en, this message translates to:
  /// **'Switch off the old link'**
  String get tripInviteOldOff;

  /// No description provided for @tripInviteOldOffDone.
  ///
  /// In en, this message translates to:
  /// **'Old link switched off.'**
  String get tripInviteOldOffDone;

  /// No description provided for @tripJoinAsks.
  ///
  /// In en, this message translates to:
  /// **'@{username} asks to join'**
  String tripJoinAsks(String username);

  /// No description provided for @tripJoinRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent. When the Organiser approves you, the trip appears among yours.'**
  String get tripJoinRequestSent;

  /// No description provided for @driveUploadOnSave.
  ///
  /// In en, this message translates to:
  /// **'{name} · uploads when you save'**
  String driveUploadOnSave(String name);

  /// No description provided for @driveUploadRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get driveUploadRemove;

  /// No description provided for @driveSavingUpload.
  ///
  /// In en, this message translates to:
  /// **'Uploading to Drive…'**
  String get driveSavingUpload;

  /// No description provided for @driveSaveUploadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The file did not reach Drive'**
  String get driveSaveUploadFailedTitle;

  /// No description provided for @driveSaveUploadFailedBody.
  ///
  /// In en, this message translates to:
  /// **'You can try again, save the form without the file or go back to the form.'**
  String get driveSaveUploadFailedBody;

  /// No description provided for @driveSaveWithoutFile.
  ///
  /// In en, this message translates to:
  /// **'Save without the file'**
  String get driveSaveWithoutFile;

  /// No description provided for @driveSaveBackToForm.
  ///
  /// In en, this message translates to:
  /// **'Back to the form'**
  String get driveSaveBackToForm;

  /// No description provided for @driveSaveFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The form was not saved'**
  String get driveSaveFailedTitle;

  /// No description provided for @driveSaveFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The file is already in Drive: Try again saves with the same file. If you close the form, the file just uploaded goes to the Drive trash.'**
  String get driveSaveFailedBody;

  /// No description provided for @driveSaveClose.
  ///
  /// In en, this message translates to:
  /// **'Close the form'**
  String get driveSaveClose;

  /// No description provided for @driveRenameKept.
  ///
  /// In en, this message translates to:
  /// **'Saved. The file on Drive keeps its old name.'**
  String get driveRenameKept;

  /// No description provided for @itineraryTimeBad.
  ///
  /// In en, this message translates to:
  /// **'Write the time like 21:30.'**
  String get itineraryTimeBad;

  /// No description provided for @itineraryEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'The end is before the start.'**
  String get itineraryEndBeforeStart;

  /// No description provided for @itineraryEndWithoutStart.
  ///
  /// In en, this message translates to:
  /// **'Write the start time too.'**
  String get itineraryEndWithoutStart;

  /// No description provided for @tripInformationOtherCity.
  ///
  /// In en, this message translates to:
  /// **'Other city'**
  String get tripInformationOtherCity;

  /// No description provided for @tripInformationRemoveCityTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {city}?'**
  String tripInformationRemoveCityTitle(Object city);

  /// No description provided for @tripInformationRemoveCityBody.
  ///
  /// In en, this message translates to:
  /// **'The items of the trip in this city stay.'**
  String get tripInformationRemoveCityBody;

  /// No description provided for @memoryLinkAlbum.
  ///
  /// In en, this message translates to:
  /// **'Link an album'**
  String get memoryLinkAlbum;

  /// No description provided for @memoryPhotosEmpty.
  ///
  /// In en, this message translates to:
  /// **'No albums yet. Tap \"Link an album\" and paste the link from Google Photos, iCloud or another site: only the link is saved here.'**
  String get memoryPhotosEmpty;

  /// No description provided for @driveUseFolder.
  ///
  /// In en, this message translates to:
  /// **'Use the Drive folder'**
  String get driveUseFolder;

  /// No description provided for @driveUseFolderShareLine.
  ///
  /// In en, this message translates to:
  /// **'Others can open it only if the folder is shared with them.'**
  String get driveUseFolderShareLine;

  /// No description provided for @driveUseFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive folder'**
  String get driveUseFolderTitle;

  /// No description provided for @driveUseFolderNoneOwner.
  ///
  /// In en, this message translates to:
  /// **'This trip has no Drive folder yet.'**
  String get driveUseFolderNoneOwner;

  /// No description provided for @driveUseFolderNoneOther.
  ///
  /// In en, this message translates to:
  /// **'Ask the Organiser to link the Drive folder.'**
  String get driveUseFolderNoneOther;

  /// No description provided for @driveUseFolderConnect.
  ///
  /// In en, this message translates to:
  /// **'Link the folder'**
  String get driveUseFolderConnect;

  /// No description provided for @driveUseFolderPopupClosed.
  ///
  /// In en, this message translates to:
  /// **'The Google window was closed or the browser blocked it. If the browser blocks pop-ups, allow them for this site and try again.'**
  String get driveUseFolderPopupClosed;

  /// No description provided for @driveUseFolderAdded.
  ///
  /// In en, this message translates to:
  /// **'Folder link added.'**
  String get driveUseFolderAdded;

  /// No description provided for @driveUseFolderAlready.
  ///
  /// In en, this message translates to:
  /// **'This folder is already among the links.'**
  String get driveUseFolderAlready;

  /// No description provided for @driveUseFolderFull.
  ///
  /// In en, this message translates to:
  /// **'There is no room for another link.'**
  String get driveUseFolderFull;

  /// No description provided for @driveFolderLinkName.
  ///
  /// In en, this message translates to:
  /// **'Drive folder · {name}'**
  String driveFolderLinkName(String name);

  /// No description provided for @driveFolderLinkPlain.
  ///
  /// In en, this message translates to:
  /// **'Drive folder'**
  String get driveFolderLinkPlain;

  /// No description provided for @memoryAlbumDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Trip photos'**
  String get memoryAlbumDefaultName;

  /// No description provided for @checklistDragHandle.
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to move'**
  String get checklistDragHandle;

  /// No description provided for @itineraryReorderFew.
  ///
  /// In en, this message translates to:
  /// **'Reorder moves the items without a time: at least two are needed. Items with a time stay in time order.'**
  String get itineraryReorderFew;

  /// No description provided for @tripInviteNotCopied.
  ///
  /// In en, this message translates to:
  /// **'Link created, but not copied. Tap Copy again.'**
  String get tripInviteNotCopied;

  /// No description provided for @itineraryShareCopied.
  ///
  /// In en, this message translates to:
  /// **'This browser cannot share: the day plan was copied, paste it where you like.'**
  String get itineraryShareCopied;

  /// No description provided for @itineraryShareFailed.
  ///
  /// In en, this message translates to:
  /// **'The plan could not be shared or copied.'**
  String get itineraryShareFailed;

  /// No description provided for @speseSplitPercentLeft.
  ///
  /// In en, this message translates to:
  /// **'Left to reach 100%: {percent}%'**
  String speseSplitPercentLeft(String percent);

  /// No description provided for @speseSplitPercentDone.
  ///
  /// In en, this message translates to:
  /// **'Total 100%: it adds up.'**
  String get speseSplitPercentDone;

  /// No description provided for @speseSplitPercentOver.
  ///
  /// In en, this message translates to:
  /// **'Over 100% by: {percent}%'**
  String speseSplitPercentOver(String percent);

  /// No description provided for @budgetRevisionBadTotal.
  ///
  /// In en, this message translates to:
  /// **'The total is not a valid amount.'**
  String get budgetRevisionBadTotal;

  /// No description provided for @budgetRevisionBadAmount.
  ///
  /// In en, this message translates to:
  /// **'The amount for {name} is not valid.'**
  String budgetRevisionBadAmount(String name);

  /// No description provided for @budgetRevisionOverTotal.
  ///
  /// In en, this message translates to:
  /// **'The amount for {name} is more than the total {total}.'**
  String budgetRevisionOverTotal(String name, String total);

  /// No description provided for @budgetRevisionSharesOff.
  ///
  /// In en, this message translates to:
  /// **'The shares add up to {shares}, but the total is {total}.'**
  String budgetRevisionSharesOff(String shares, String total);

  /// No description provided for @budgetRevisionPaidOver.
  ///
  /// In en, this message translates to:
  /// **'Who paid adds up to {paid}, more than the total {total}.'**
  String budgetRevisionPaidOver(String paid, String total);

  /// No description provided for @budgetRevisionPlannedPaid.
  ///
  /// In en, this message translates to:
  /// **'The status is “Planned”: nobody should have paid yet. Set who paid to 0 or change the status.'**
  String get budgetRevisionPlannedPaid;

  /// No description provided for @budgetRevisionOutstandingFull.
  ///
  /// In en, this message translates to:
  /// **'The status is “Outstanding”: who paid must add up to less than {total}.'**
  String budgetRevisionOutstandingFull(String total);

  /// No description provided for @budgetRevisionPaidShort.
  ///
  /// In en, this message translates to:
  /// **'The status is “Paid”: who paid adds up to {paid}, but it must be {total}.'**
  String budgetRevisionPaidShort(String paid, String total);

  /// No description provided for @tripDatesOutsideStays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stay} other{{count} stays}}'**
  String tripDatesOutsideStays(int count);

  /// No description provided for @tripDatesOutsideTransports.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transport} other{{count} transports}}'**
  String tripDatesOutsideTransports(int count);

  /// No description provided for @tripDatesOutsideBookings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking} other{{count} bookings}}'**
  String tripDatesOutsideBookings(int count);

  /// No description provided for @tripDatesShiftTitle.
  ///
  /// In en, this message translates to:
  /// **'The return moves too'**
  String get tripDatesShiftTitle;

  /// No description provided for @tripDatesShiftBody.
  ///
  /// In en, this message translates to:
  /// **'The departure is after the old return: the return moves to {date}, so the trip stays {days, plural, =1{1 day} other{{days} days}} long.'**
  String tripDatesShiftBody(String date, int days);

  /// No description provided for @itineraryDayStillEmpty.
  ///
  /// In en, this message translates to:
  /// **'Day still empty. Add with the +.'**
  String get itineraryDayStillEmpty;

  /// No description provided for @sectionsSummaryNotesAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 note} other{{count} notes}}'**
  String sectionsSummaryNotesAll(int count);

  /// No description provided for @noteAddTemplateHintV2.
  ///
  /// In en, this message translates to:
  /// **'Useful info, phrases, contacts'**
  String get noteAddTemplateHintV2;

  /// No description provided for @faqA5V2.
  ///
  /// In en, this message translates to:
  /// **'Only the organiser invites. In the trip open More > Travellers and tap \"Invite traveller\", then share the link. Whoever opens it asks to join: the organiser accepts the request in Travellers. You can turn the link off or make a new one.'**
  String get faqA5V2;

  /// No description provided for @faqA6V2.
  ///
  /// In en, this message translates to:
  /// **'It depends on the role. The organiser can do everything; \"Can edit\" adds and changes items; \"Read only\" only looks. You see the roles in More > Travellers > Roles and permissions. Only the organiser deletes the trip.'**
  String get faqA6V2;

  /// No description provided for @faqA7V2.
  ///
  /// In en, this message translates to:
  /// **'In More > Travellers tap your name, then \"Leave trip\". The organiser first passes the role to someone else, or deletes the trip.'**
  String get faqA7V2;

  /// No description provided for @faqA10V2.
  ///
  /// In en, this message translates to:
  /// **'In Expenses tap \"Accounts\": you see who owes whom. When a refund is done, also outside the app, whoever gave the money taps \"I paid\" and whoever got it taps \"I confirm\".'**
  String get faqA10V2;

  /// No description provided for @faqA14V2.
  ///
  /// In en, this message translates to:
  /// **'In Settings > Privacy and legal > Data export: you get one file with your profile and the data of your trips.'**
  String get faqA14V2;

  /// No description provided for @searchFilterSection.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get searchFilterSection;

  /// No description provided for @searchFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchFilterAll;

  /// No description provided for @tripHomeMemoriesHint.
  ///
  /// In en, this message translates to:
  /// **'Read the diary again and open the trip albums.'**
  String get tripHomeMemoriesHint;

  /// No description provided for @tripHomeExportHint.
  ///
  /// In en, this message translates to:
  /// **'The trip PDF, to keep or to share.'**
  String get tripHomeExportHint;

  /// No description provided for @staysTypeToChoose.
  ///
  /// In en, this message translates to:
  /// **'To choose'**
  String get staysTypeToChoose;

  /// No description provided for @speseNotPaidYet.
  ///
  /// In en, this message translates to:
  /// **'Not paid yet'**
  String get speseNotPaidYet;

  /// No description provided for @b6MineTitle.
  ///
  /// In en, this message translates to:
  /// **'My expenses'**
  String get b6MineTitle;

  /// No description provided for @b6AmountsIn.
  ///
  /// In en, this message translates to:
  /// **'Amounts in {symbol}'**
  String b6AmountsIn(String symbol);

  /// No description provided for @itineraryEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get itineraryEditTitle;

  /// No description provided for @itineraryBlockActualReal.
  ///
  /// In en, this message translates to:
  /// **'How it really went'**
  String get itineraryBlockActualReal;

  /// No description provided for @itineraryTimePick.
  ///
  /// In en, this message translates to:
  /// **'Pick a time'**
  String get itineraryTimePick;

  /// No description provided for @itineraryEmptyStateNamed.
  ///
  /// In en, this message translates to:
  /// **'You build the itinerary: add the items you want, one at a time, with \"Add item\" or from the section cards.'**
  String get itineraryEmptyStateNamed;

  /// No description provided for @transportSharedExpense.
  ///
  /// In en, this message translates to:
  /// **'One expense for the outbound and return'**
  String get transportSharedExpense;

  /// No description provided for @destinationPickerMapLabelK.
  ///
  /// In en, this message translates to:
  /// **'World map'**
  String get destinationPickerMapLabelK;

  /// No description provided for @destinationPickerConfirmK.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get destinationPickerConfirmK;

  /// No description provided for @tripSettingsPrivacyShortK.
  ///
  /// In en, this message translates to:
  /// **'Access, invite link, Drive folder'**
  String get tripSettingsPrivacyShortK;

  /// No description provided for @tripPrivacyExternalArchiveK.
  ///
  /// In en, this message translates to:
  /// **'Drive folder'**
  String get tripPrivacyExternalArchiveK;

  /// No description provided for @tripPrivacyExternalArchiveNoneK.
  ///
  /// In en, this message translates to:
  /// **'No Drive folder is linked to this trip.'**
  String get tripPrivacyExternalArchiveNoneK;

  /// No description provided for @itineraryMapDayNone.
  ///
  /// In en, this message translates to:
  /// **'No places on this day'**
  String get itineraryMapDayNone;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'it': return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
