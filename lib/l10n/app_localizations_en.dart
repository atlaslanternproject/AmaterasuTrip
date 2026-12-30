// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get accountRecoveryTitle => 'Security and recovery';

  @override
  String get accountRecoveryStatus => 'In development';

  @override
  String get accountRecoveryStatusTitle => 'Encrypted recovery is not yet active';

  @override
  String get accountRecoveryStatusDescription => 'This feature is being developed. No backup of your data has been created through this screen.';

  @override
  String get accountRecoverySectionTitle => 'How it will work';

  @override
  String get accountRecoveryCodeTitle => 'Personal recovery code';

  @override
  String get accountRecoveryCodeDescription => 'You will be able to generate a recovery code and keep it somewhere safe.';

  @override
  String get accountRecoveryStorageTitle => 'Protected data';

  @override
  String get accountRecoveryStorageDescription => 'The code will help recover keys for data your account is still allowed to access.';

  @override
  String get accountRecoveryDeviceTitle => 'New device';

  @override
  String get accountRecoveryDeviceDescription => 'Security checks will be required before a new device can be authorised.';

  @override
  String get accountRecoveryNotice => 'Password recovery and encrypted data recovery are two different processes.';

  @override
  String get webMediaCameraTitle => 'Open the camera?';

  @override
  String get webMediaCameraBody => 'Amaterasu will open the camera if supported by your browser. Otherwise, you can choose an image from your device. No photo will be used without your choice.';

  @override
  String get webMediaGalleryTitle => 'Select a photo?';

  @override
  String get webMediaGalleryBody => 'You can choose a photo from your device. Amaterasu will only use the file you select, without accessing your entire gallery.';

  @override
  String get webMediaContinue => 'Continue';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get authWelcomeBack => 'Welcome back';

  @override
  String get authSignInSubtitle => 'Sign in to find your trips.';

  @override
  String get authContinueGoogle => 'Continue with Google';

  @override
  String get authRegisterSubtitle => 'Free. We only ask for a username, an email and a password.';

  @override
  String get authPasswordHint => 'Password';

  @override
  String get authForgotPassword => 'Recover password';

  @override
  String get authInsertEmail => 'Enter Email';

  @override
  String get authCancel => 'Cancel';

  @override
  String get authPasswordResetEmailSent => 'We\'ve sent you an email to reset your password. Check your inbox and, if you can\'t find it, your Spam or Junk folder.';

  @override
  String get authContinue => 'Continue';

  @override
  String get authForgotPasswordQuestion => 'Forgot your password?';

  @override
  String get authStaySignedIn => 'Stay signed in';

  @override
  String get authSigningIn => 'Signing in...';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authNoAccountRegister => 'Don\'t have an account? Register';

  @override
  String get authLoginErrorUserNotFound => 'No traveler found with these credentials.';

  @override
  String get authLoginErrorWrongPassword => 'The password you entered is incorrect.';

  @override
  String get authLoginErrorInvalidEmail => 'This email doesn\'t seem to be valid.';

  @override
  String get authLoginErrorGeneric => 'Access denied. Try again.';

  @override
  String get authCreateAccount => 'Create your account';

  @override
  String get authUsernameHint => 'Username';

  @override
  String get authEmailHint => 'Email';

  @override
  String get authConfirmPasswordHint => 'Confirm password';

  @override
  String get authRegister => 'Register';

  @override
  String get authRegisterFillFields => 'Please complete all required fields.';

  @override
  String get authRegisterPasswordsMismatch => 'The passwords do not match.';

  @override
  String get authRegisterEmailAlreadyInUse => 'An account already exists with this email address.';

  @override
  String get authRegisterWeakPassword => 'The password you chose is too weak.';

  @override
  String get authRegisterInvalidEmail => 'The email address you entered is not valid.';

  @override
  String get authRegisterGenericError => 'Unable to complete registration. Please try again.';

  @override
  String get authAlreadyHaveAccountSignIn => 'Already have an account? Sign in';

  @override
  String get authGoogleSignInError => 'Unable to complete Google sign-in.';

  @override
  String get authGoogleSigningIn => 'Signing in with Google...';

  @override
  String get authRetry => 'Try again';

  @override
  String get authVerifyEmailNotVerified => 'Your email address has not been verified yet. Check your inbox and, if you can\'t find the email, your Spam or Junk folder.';

  @override
  String get authVerifyEmailSent => 'Verification email sent. Check your inbox and, if you can\'t find it, your Spam or Junk folder.';

  @override
  String get authVerifyEmailTitle => 'Verify your email address';

  @override
  String get authVerifyEmailDescription => 'We sent a verification email to your address.\n\nOpen it and confirm your account before entering the Tavern.\n\nIf you don\'t find it, check your Spam or Junk folder!';

  @override
  String get authVerifyEmailConfirmed => 'I\'ve verified it';

  @override
  String get authVerifyEmailResend => 'Resend email';

  @override
  String get authVerifyCheckMail => 'Check your email';

  @override
  String authVerifySentTo(String email) {
    return 'We sent a link to $email. Open it to activate the account.';
  }

  @override
  String get authVerifyHikari => 'If you can’t find it, look in Spam or Promotions too.';

  @override
  String get authVerifyContinue => 'I’ve verified, continue';

  @override
  String get authVerifyResendLink => 'Send me the link again';

  @override
  String authVerifyWait(int seconds) {
    return 'You can ask again in $seconds seconds.';
  }

  @override
  String get createUsernameTitle => 'Create Username';

  @override
  String get createUsernameSubtitle => 'Choose your traveler name';

  @override
  String get createUsernameContinue => 'Continue';

  @override
  String get createUsernameRequired => 'Enter a username';

  @override
  String get createUsernameGoogleUserNotFound => 'Google user not found. Try again';

  @override
  String get createUsernameAlreadyTaken => 'This username is already in use. Choose another one.';

  @override
  String get createUsernameAsk => 'What should we call you?';

  @override
  String get createUsernameOnlyThis => 'Other travellers will only see this name. Never your full name.';

  @override
  String get createUsernameLabel => 'Username';

  @override
  String get createUsernameRules => '3 to 20 characters, letters and numbers';

  @override
  String get createUsernameAvailable => 'Available ✓';

  @override
  String get createUsernameTaken => 'Already taken';

  @override
  String get createUsernameHikari => 'Nice to meet you! I’m Hikari, I’ll travel with you.';

  @override
  String get createUsernameStart => 'Start';

  @override
  String get commonOr => 'or';

  @override
  String get commonDiscordSignIn => 'Sign in with Discord';

  @override
  String get commonGoogleSignIn => 'Sign in with Google';

  @override
  String get settingsProfile => 'Profile';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsPrivacy => 'Privacy and legal';

  @override
  String get settingsDataSync => 'Online/offline data';

  @override
  String get settingsInformation => 'Information';

  @override
  String settingsLanguageName(String languageCode) {
    String _temp0 = intl.Intl.selectLogic(
      languageCode,
      {
        'it': 'Italian',
        'en': 'English',
        'other': 'Language',
      },
    );
    return '$_temp0';
  }

  @override
  String get bottomBarHome => 'Home';

  @override
  String get bottomBarTrips => 'Trips';

  @override
  String get bottomBarSettings => 'Settings';

  @override
  String get appName => 'Amaterasu Trip';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAccountSubtitle => 'Manage your account, password and data';

  @override
  String get settingsLanguageSubtitle => 'Choose the app language';

  @override
  String get settingsProfileSubtitle => 'Personalize your profile';

  @override
  String get settingsPrivacySubtitle => 'Policy, permissions, consents, export and compliance';

  @override
  String get settingsDataSyncSubtitle => 'Manage data and synchronization';

  @override
  String get settingsInformationSubtitle => 'App status, credits and licenses';

  @override
  String get settingsAccessibility => 'Accessibility';

  @override
  String get settingsAccessibilitySubtitle => 'Text, font, animations';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsGroupPrivacy => 'Privacy and help';

  @override
  String get settingsProfileAndAccount => 'Profile';

  @override
  String get settingsAppearanceShort => 'Theme, text, dates and currencies';

  @override
  String get settingsDataOffline => 'Data and offline';

  @override
  String get settingsDataOfflineSub => 'Trip data and sync';

  @override
  String settingsInfoVersion(String version) {
    return 'Version $version · what is new';
  }

  @override
  String get languageSystem => 'Same as the system';

  @override
  String get languageNote => 'Only the language of the texts changes. Date format and display currency are chosen in Appearance.';

  @override
  String get licensesSearch => 'Search a library';

  @override
  String get licensesNone => 'No library with this name.';

  @override
  String get offlineTitle => 'No connection.';

  @override
  String get offlineBody => 'What you have already opened stays readable. Changes are sent when the connection is back; expenses need the connection.';

  @override
  String get infoHikari => 'Hi! Here you find what is new in every version. When a new one comes out, I will show it to you.';

  @override
  String get infoHistory => 'Version history';

  @override
  String get infoReplay => 'See what is new again';

  @override
  String get passwordWeak => 'Weak · use at least 10 characters';

  @override
  String get passwordMedium => 'Medium · add numbers or symbols';

  @override
  String get passwordStrong => 'Strong ✓';

  @override
  String get accessReading => 'Reading';

  @override
  String get accessDyslexia => 'Dyslexia-friendly font';

  @override
  String get accessDyslexiaSub => 'Atkinson Hyperlegible';

  @override
  String get accessDyslexiaSubLexend => 'Lexend';

  @override
  String get accessSpacing => 'More space between lines and letters';

  @override
  String get accessBold => 'Bold text';

  @override
  String get accessMotion => 'Motion';

  @override
  String get accessReduceMotion => 'Reduce animations';

  @override
  String get accessReduceMotionSub => 'Hikari still, no animations';

  @override
  String get accessLongToasts => 'Longer notices';

  @override
  String get accessLongToastsSub => '10 seconds instead of 6';

  @override
  String get accessNote => 'These choices apply only on this device.';

  @override
  String get confirm => 'Confirm';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountEmailSubtitle => 'Manage your email address';

  @override
  String get accountEmailCurrent => 'Email address';

  @override
  String get accountEmailVerified => 'Email verified';

  @override
  String get accountEmailNotVerified => 'Email not verified';

  @override
  String get accountEmailVerify => 'Verify email';

  @override
  String get accountEmailChange => 'Change email';

  @override
  String get accountEmailNew => 'New email address';

  @override
  String get accountEmailConfirmChange => 'Confirm email change';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordSubtitle => 'Manage your password';

  @override
  String get accountPasswordChange => 'Change password';

  @override
  String get accountPasswordRecover => 'Recover password';

  @override
  String get accountLinkedAccounts => 'Linked accounts';

  @override
  String get accountLinkedAccountsSubtitle => 'Manage your linked accounts';

  @override
  String get accountGoogleManaged => 'You sign in with Google: change it in your Google account';

  @override
  String accountSignInWith(String ways) {
    return 'You sign in with: $ways';
  }

  @override
  String get accountWayPassword => 'email and password';

  @override
  String get accountWayGoogle => 'Google';

  @override
  String get accountSession => 'Session';

  @override
  String get accountSessionSubtitle => 'Manage access to your account';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteDescription => 'Deleting your account is permanent and will remove the associated data.';

  @override
  String get accountLogout => 'Sign out';

  @override
  String get accountEmailCurrentPassword => 'Current password';

  @override
  String get accountEmailVerificationSent => 'Verification email sent. Also check your Spam or Junk folder.';

  @override
  String get accountEmailVerifiedDescription => 'Your email address is verified.';

  @override
  String get accountEmailChangeDescription => 'Change the email address associated with your account.';

  @override
  String get accountEmailUnavailable => 'Email address unavailable';

  @override
  String get accountEmailErrorInvalidPassword => 'The current password is incorrect.';

  @override
  String get accountEmailErrorAlreadyInUse => 'This email address is already associated with an account.';

  @override
  String get accountEmailErrorInvalidEmail => 'Enter a valid email address.';

  @override
  String get accountEmailErrorRecentLogin => 'For security reasons, please sign in again and try again.';

  @override
  String get accountEmailErrorTooManyRequests => 'Too many requests have been made. Please try again later.';

  @override
  String get accountEmailErrorUserNotFound => 'The account could not be found.';

  @override
  String get accountEmailErrorGeneric => 'The operation could not be completed.';

  @override
  String get cancel => 'Cancel';

  @override
  String get accountEmailChangeLogoutWarning => 'After changing your email address, you will be signed out for security reasons. You will need to sign in again with your new email address.';

  @override
  String get accountEmailChangeContinue => 'Continue';

  @override
  String get accountLogoutTitle => 'Log out of Amaterasu Trip?';

  @override
  String get accountLogoutDescription => 'Your session will be closed on this device.';

  @override
  String get accountLogoutStay => 'Stay';

  @override
  String get accountLogoutConfirm => 'Log out';

  @override
  String get accountPasswordChangeDescription => 'Change the password associated with your account';

  @override
  String get accountPasswordRecoverSubtitle => 'Send an email to reset your password';

  @override
  String get accountPasswordCurrent => 'Current password';

  @override
  String get accountPasswordNew => 'New password';

  @override
  String get accountPasswordConfirmNew => 'Confirm new password';

  @override
  String get accountPasswordConfirmChange => 'Change password';

  @override
  String get accountPasswordChanging => 'Changing...';

  @override
  String get accountPasswordChanged => 'Password changed successfully.';

  @override
  String get accountPasswordSendReset => 'Send email';

  @override
  String accountPasswordRecoverDescription(String email) {
    return 'We\'ll send a password reset email to $email.';
  }

  @override
  String get accountPasswordResetSent => 'Password recovery email sent. Check your inbox and also your Spam or Junk folder.';

  @override
  String get accountPasswordManagedByProvider => 'This account does not use an Amaterasu Trip password. Your password is managed by the provider you used to sign in.';

  @override
  String get accountPasswordErrorEmptyFields => 'Please fill in all fields.';

  @override
  String get accountPasswordErrorWeak => 'The new password must be at least 6 characters long.';

  @override
  String get accountPasswordErrorMismatch => 'The new passwords do not match.';

  @override
  String get accountPasswordErrorSamePassword => 'The new password must be different from your current password.';

  @override
  String get accountPasswordErrorWrongCurrent => 'The current password is incorrect.';

  @override
  String get accountPasswordErrorRecentLogin => 'For security reasons, please sign in again and try again.';

  @override
  String get accountPasswordErrorTooManyRequests => 'Too many requests have been made. Please try again later.';

  @override
  String get accountPasswordErrorUserNotFound => 'The account could not be found.';

  @override
  String get accountPasswordErrorNoEmail => 'No email address is available for this account.';

  @override
  String get accountPasswordErrorGeneric => 'The operation could not be completed.';

  @override
  String get accountDeleteIntro => 'Permanently delete your Amaterasu account.';

  @override
  String get accountDeleteWarning => 'This action is irreversible. The data associated with your account will be removed and cannot be recovered.';

  @override
  String get accountDeleteButton => 'Delete account';

  @override
  String get accountDeleteDialogTitle => 'Delete account';

  @override
  String get accountDeleteDialogIntro => 'You are about to permanently delete your Amaterasu account.';

  @override
  String get accountDeleteDialogData => 'Your account\'s personal data will be deleted and, in the trips where you are a traveller, your notes, personal checklists and private budget; shared expenses stay with your name.';

  @override
  String get accountDeleteDialogIrreversible => 'This action is irreversible and deleted data cannot be recovered.';

  @override
  String get accountDeleteDialogConfirmation => 'I understand that the deletion is permanent.';

  @override
  String get accountDeleteTypeWord => 'DELETE';

  @override
  String accountDeleteTypeLabel(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get accountDeleteLoading => 'Deleting account...';

  @override
  String get accountDeleteCancel => 'Cancel';

  @override
  String get accountDeleteConfirmButton => 'Delete permanently';

  @override
  String get accountDeleteReauthenticationTitle => 'Confirm your identity';

  @override
  String get accountDeleteReauthenticationPasswordDescription => 'To continue deleting your account, enter your current password.';

  @override
  String get accountDeleteReauthenticationPasswordLabel => 'Current password';

  @override
  String get accountDeleteReauthenticationConfirm => 'Confirm';

  @override
  String get accountDeleteReauthenticationWrongPassword => 'The password you entered is incorrect.';

  @override
  String get accountDeleteReauthenticationCancelled => 'Identity verification was cancelled.';

  @override
  String get accountDeleteReauthenticationGoogleMismatch => 'You must use the same Google account linked to Amaterasu.';

  @override
  String get accountDeleteReauthenticationFailed => 'We could not verify your identity. Please try again.';

  @override
  String get accountDeleteReauthenticationUnsupported => 'This sign-in method is not yet supported for identity verification.';

  @override
  String get accountDeleteError => 'We could not complete the account deletion. No further data will be deleted. Please try again.';

  @override
  String get accountDeleteBlockedByTrips => 'Before deleting your account, delete the trips you organise. You will leave the other trips automatically.';

  @override
  String get privacyTitle => 'Privacy and legal';

  @override
  String get privacyIntro => 'Learn how Amaterasu manages your data, app permissions and privacy choices.';

  @override
  String get privacyGroupConsents => 'Consents and permissions';

  @override
  String get privacyGroupData => 'Your data';

  @override
  String get privacyGroupRules => 'Rules and policy';

  @override
  String get privacyDataTitle => 'Privacy Policy';

  @override
  String get privacyDataSubtitle => 'Learn what data Amaterasu uses and how it is managed.';

  @override
  String get privacyPermissionsTitle => 'Permissions';

  @override
  String get privacyPermissionsSubtitle => 'Information about permissions the app may request.';

  @override
  String get privacyConsentTitle => 'Consent';

  @override
  String get privacyConsentSubtitle => 'Learn how consent and optional features are managed.';

  @override
  String get privacyExportTitle => 'Data export';

  @override
  String get privacyExportSubtitle => 'Download a copy of your data in a file.';

  @override
  String get privacyPermissionsIntro => 'Amaterasu is a website: it asks the browser for a permission only when you use the feature that needs it, never on opening.';

  @override
  String get privacyPermissionsNotificationsTitle => 'Notifications';

  @override
  String get privacyPermissionsNotificationsBody => 'Amaterasu does not send notifications today and does not ask for permission to do so.';

  @override
  String get privacyPermissionsMediaTitle => 'Photos and media';

  @override
  String get privacyPermissionsMediaBody => 'You choose photos and documents from your device. They go to your Google Drive, in the trip folder, with the Google drive.file permission: the app only sees files it created or that you picked, not the rest of your Drive.';

  @override
  String get privacyPermissionsLocationTitle => 'Location';

  @override
  String get privacyPermissionsLocationBody => 'Location is used only when you tap \"Near me\" in the Map: the browser asks for permission, the position is used to show nearby places and is not saved.';

  @override
  String get privacyConsentIntro => 'Features required for account operation do not involve marketing consent. Any optional feature requiring specific consent will be presented separately.';

  @override
  String get privacyConsentRequiredTitle => 'Required services';

  @override
  String get privacyConsentRequiredBody => 'Authentication and account management use the data required to provide the service requested by the user.';

  @override
  String get privacyConsentOptionalTitle => 'Optional consent';

  @override
  String get privacyConsentOptionalBody => 'Amaterasu does not currently use consent for personalised advertising, marketing or the sale of personal data.';

  @override
  String get privacyConsentFutureTitle => 'Future features';

  @override
  String get privacyConsentFutureBody => 'If services requiring optional consent are introduced in the future, you will be able to accept or refuse them separately without affecting consent choices already made.';

  @override
  String get privacyExportHeading => 'A copy of your data';

  @override
  String get privacyExportBody => 'The file (JSON format) contains your profile, your reports and, for every trip you are part of, the data you see in the app: sections, shared notes and checklists plus your private ones, the expenses you take part in, your private expenses and budget. It is created in the browser and goes through no server: keep it as a backup.';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileFullName => 'Full name';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileFirstName => 'First name';

  @override
  String get profileLastName => 'Last name';

  @override
  String get profileBioHint => 'Tell us something about yourself';

  @override
  String get profileSave => 'Save';

  @override
  String get profileSaveSuccess => 'Profile updated.';

  @override
  String get profileSaveError => 'The profile could not be updated.';

  @override
  String get profileBioTooLong => 'Your bio can contain up to 200 characters.';

  @override
  String get unsavedChangesTitle => 'Are you sure you want to leave without saving?';

  @override
  String get unsavedChangesMessage => 'You have unsaved changes.';

  @override
  String get unsavedChangesDiscard => 'Leave without saving';

  @override
  String get unsavedChangesSaveAndExit => 'Save and leave';

  @override
  String get unsavedChangesCancel => 'Cancel';

  @override
  String get profileChangeUsername => 'Change username';

  @override
  String get profileNewUsername => 'New username';

  @override
  String get profileUsernameRequired => 'Enter a username.';

  @override
  String get profileUsernameAlreadyInUse => 'This username is already in use.';

  @override
  String get profileUsernameChangeSuccess => 'Username updated.';

  @override
  String get profileUsernameChangeError => 'The username could not be updated.';

  @override
  String get profileUsernameConfirm => 'Confirm change';

  @override
  String get profileUsernameChanging => 'Updating...';

  @override
  String get profileEmailReadOnly => 'Your email address can be changed from the Account section.';

  @override
  String get profilePhotoCamera => 'Take a photo';

  @override
  String get profilePhotoGallery => 'Choose from gallery';

  @override
  String get profilePhotoRemove => 'Remove photo';

  @override
  String get profilePhotoPickerError => 'The photo could not be selected.';

  @override
  String get profilePhotoRemoveError => 'Unable to remove profile photo.';

  @override
  String get informationApp => 'App status';

  @override
  String get informationAppSubtitle => 'Version with what\'s new and build';

  @override
  String get informationCredits => 'Credits and licenses';

  @override
  String get informationCreditsSubtitle => 'Who develops it, technologies and open source licenses';

  @override
  String get informationAppName => 'Application name';

  @override
  String get informationVersion => 'Version';

  @override
  String get informationBuild => 'Build';

  @override
  String get informationOpenSourceLicenses => 'Open-source licences';

  @override
  String get informationOpenSourceLicensesSubtitle => 'View licences for the software used';

  @override
  String get informationCreditsDevelopedBy => 'Developed by';

  @override
  String get informationCreditsTeam => 'Atlas Lantern Team';

  @override
  String get informationCreditsTechnologies => 'Technologies and services';

  @override
  String get informationCreditsTechnologiesSubtitle => 'Technologies and services used by Amaterasu Trip';

  @override
  String get dataSyncSection => 'Synchronisation';

  @override
  String get dataSyncSectionSubtitle => 'Manage data synchronisation';

  @override
  String get dataStorageSection => 'Storage';

  @override
  String get dataStorageSectionSubtitle => 'Manage offline data and storage usage';

  @override
  String get dataConnectionSection => 'Connection';

  @override
  String get dataConnectionSectionSubtitle => 'Manage how Amaterasu Trip uses your connection';

  @override
  String get dataSyncEnabled => 'Data synchronisation';

  @override
  String get dataSyncEnabledSubtitle => 'Allow data to synchronise when you are online';

  @override
  String get dataSyncNow => 'Sync now';

  @override
  String get dataSyncNowSubtitle => 'Manually synchronise pending data';

  @override
  String get dataSyncLast => 'Last synchronisation';

  @override
  String get dataSyncNever => 'Never';

  @override
  String get dataSyncStatus => 'Synchronisation status';

  @override
  String get dataSyncStatusUnavailable => 'Not yet available';

  @override
  String get dataOfflineAvailable => 'Offline data';

  @override
  String get dataOfflineAvailableSubtitle => 'View content saved on this device';

  @override
  String get dataStorageUsed => 'Storage used';

  @override
  String get dataStorageUsedUnavailable => 'No offline data available';

  @override
  String get dataManageOffline => 'Manage offline data';

  @override
  String get dataManageOfflineSubtitle => 'Manage content available without an internet connection';

  @override
  String get dataClearOffline => 'Clear offline data';

  @override
  String get dataClearOfflineSubtitle => 'Remove already synchronised offline copies from this device';

  @override
  String get dataWifiOnly => 'Sync on Wi-Fi only';

  @override
  String get dataWifiOnlySubtitle => 'Avoid synchronisation over mobile data';

  @override
  String get dataMobileData => 'Use mobile data';

  @override
  String get dataMobileDataSubtitle => 'Allow synchronisation over a mobile network';

  @override
  String get dataAutomaticDownloads => 'Automatic downloads';

  @override
  String get dataAutomaticDownloadsSubtitle => 'Automatically download content available offline';

  @override
  String get tripsTitle => 'My trips';

  @override
  String get tripsNewTrip => 'New trip';

  @override
  String get tripsInProgress => 'In progress';

  @override
  String get tripsUpcoming => 'Upcoming';

  @override
  String get tripsCompleted => 'Completed';

  @override
  String get tripsGroupNow => 'Ongoing and upcoming';

  @override
  String get tripsGroupArchive => 'Archive';

  @override
  String tripsSummary(int count, int planned) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips',
      one: '1 trip',
    );
    return '$_temp0 · $planned planned';
  }

  @override
  String tripsInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'in $days days',
      one: 'in 1 day',
      zero: 'leaving today',
    );
    return '$_temp0';
  }

  @override
  String tripsTravellers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count travellers',
      one: '1 traveller',
    );
    return '$_temp0';
  }

  @override
  String get tripsDone => 'Finished';

  @override
  String get tripsArchived => 'Archived';

  @override
  String get tripsFilterShow => 'Show';

  @override
  String get tripsFilterAll => 'All';

  @override
  String tripsDayProgress(int currentDay, int totalDays) {
    return 'Day $currentDay of $totalDays';
  }

  @override
  String get tripsCompletedStatus => 'Trip completed';

  @override
  String get createTripTitle => 'New trip';

  @override
  String get createTripChangePhoto => 'Change photo';

  @override
  String get createTripName => 'Trip name';

  @override
  String get createTripNameHint => 'e.g. Japan 2027';

  @override
  String get createTripDestination => 'Destination';

  @override
  String get createTripDestinationHint => 'Choose a destination';

  @override
  String get createTripDates => 'DATES';

  @override
  String get createTripDepartureDate => 'Departure';

  @override
  String get createTripReturnDate => 'Return';

  @override
  String get createTripCurrency => 'Main currency';

  @override
  String get createTripCurrencyHint => 'Choose a currency';

  @override
  String get createTripStorageSection => 'TRIP STORAGE';

  @override
  String get createTripStorage => 'Configure storage';

  @override
  String get createTripStorageConfigured => 'CONFIGURED';

  @override
  String get createTripStorageRequirementsTitle => 'Complete your trip first';

  @override
  String get createTripStorageRequirementsMessage => 'To configure storage, complete the following first:';

  @override
  String get createTripStorageSubtitle => 'Connect Google Drive, OneDrive or Dropbox.';

  @override
  String get createTripCreate => 'CREATE TRIP';

  @override
  String get createTripStepNameDates => 'Name and dates';

  @override
  String get createTripStepDestination => 'Destination';

  @override
  String get createTripStepCover => 'Cover';

  @override
  String get createTripStepFolder => 'Memories folder';

  @override
  String createTripStepsDuration(int days, int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    String _temp1 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights nights',
      one: '1 night',
      zero: 'no nights',
    );
    return '$_temp0, $_temp1. The dates set the phases: Before, During, After.';
  }

  @override
  String get createTripStepsWhere => 'Where are you going?';

  @override
  String get createTripAddCity => 'Add another city';

  @override
  String get createTripRemoveCity => 'Remove the city';

  @override
  String get createTripCitiesHint => 'You can choose more than one city.';

  @override
  String createTripLocalCurrency(String currency) {
    return 'Local currency: $currency.';
  }

  @override
  String get createTripCoverHint => 'Ready-made covers (theme colours) or your own photo.';

  @override
  String get createTripCoverOwn => 'Upload your own photo';

  @override
  String get createTripCoverDawn => 'Dawn';

  @override
  String get createTripCoverSunset => 'Sunset';

  @override
  String get createTripCoverSea => 'Sea';

  @override
  String get createTripCoverMountain => 'Mountains';

  @override
  String get createTripCoverCity => 'City';

  @override
  String get createTripCoverNight => 'Night';

  @override
  String get createTripCoverSakura => 'Sakura';

  @override
  String get createTripCoverSand => 'Sand';

  @override
  String get createTripFolderHikari => 'Memory photos, receipts, bookings, tickets and PDFs go in the trip’s Google Drive folder. The app only saves the link.';

  @override
  String get createTripFolderChoose => 'Choose or create the folder';

  @override
  String get createTripFolderOptional => 'Optional: you can do it later too.';

  @override
  String get createTripCreateSteps => 'Create the trip';

  @override
  String tripCreatedTitle(String tripName) {
    return '$tripName is ready!';
  }

  @override
  String get tripCreatedSubtitle => 'Your trip has been created. Invite your travel companions or enter the trip and start organising it.';

  @override
  String get tripCreatedInviteTravellers => 'Invite travellers';

  @override
  String get tripCreatedCopyLink => 'Copy link';

  @override
  String get tripCreatedShare => 'Share';

  @override
  String get tripCreatedEnterTrip => 'Enter trip';

  @override
  String tripCreatedDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days to go.',
      one: '1 day to go.',
      zero: 'You leave today.',
    );
    return '$_temp0';
  }

  @override
  String get tripCreatedImportant => 'Shall we start with the important things?';

  @override
  String get tripCreatedInviteHint => 'A link to send to the group';

  @override
  String get tripCreatedFirstStay => 'Add the first stay';

  @override
  String get tripCreatedFirstStayHint => 'It counts towards readiness';

  @override
  String get tripCreatedGoToTrip => 'Go to the trip';

  @override
  String get tripsUpcomingStatus => 'Upcoming trip';

  @override
  String get tripNavTrips => 'Trips';

  @override
  String get tripNavItinerary => 'Itinerary';

  @override
  String get tripNavBucketList => 'Bucket List';

  @override
  String get tripNavMore => 'More';

  @override
  String get tripSideBarTrip => 'Trip';

  @override
  String get tripMoreTitle => 'More';

  @override
  String get tripMoreSubtitle => 'Everything related to your trip';

  @override
  String get tripMoreRestaurants => 'Restaurants';

  @override
  String get tripMoreRestaurantsSubtitle => 'Organise restaurants and places to eat';

  @override
  String get tripMoreHotels => 'Hotels and accommodation';

  @override
  String get tripMoreHotelsSubtitle => 'Manage hotels and accommodation';

  @override
  String get tripMoreShopping => 'Shopping';

  @override
  String get tripMoreShoppingSubtitle => 'Save shops and places for shopping';

  @override
  String get tripMoreTransport => 'Transport';

  @override
  String get tripMoreTransportSubtitle => 'Organise transport for your trip';

  @override
  String get tripMoreBookings => 'Bookings';

  @override
  String get tripMoreBookingsSubtitle => 'Tickets, admissions and bookings';

  @override
  String get tripMoreSavedPlaces => 'Saved places';

  @override
  String get tripMoreSavedPlacesSubtitle => 'Keep useful places for your trip together';

  @override
  String get tripMoreMemories => 'Memories';

  @override
  String get tripMoreMemoriesSubtitle => 'Photos, videos and moments from your trip';

  @override
  String get tripMoreNotes => 'Notes';

  @override
  String get tripMoreNotesSubtitle => 'Notes and useful information';

  @override
  String get tripMoreSettings => 'Trip settings';

  @override
  String get tripMoreSettingsSubtitle => 'Manage trip information, privacy and options';

  @override
  String get tripRestaurantsTitle => 'Restaurants';

  @override
  String get tripHotelsTitle => 'Hotels and accommodation';

  @override
  String get tripStaysShort => 'Stays';

  @override
  String get tripShoppingTitle => 'Shopping';

  @override
  String get tripTransportTitle => 'Transport';

  @override
  String get tripBookingsTitle => 'Bookings';

  @override
  String get tripSavedPlacesTitle => 'Saved places';

  @override
  String get tripMemoriesTitle => 'Memories';

  @override
  String get tripNotesTitle => 'Notes';

  @override
  String get tripSettingsTitle => 'Trip settings';

  @override
  String get tripSettingsSubtitle => 'Manage this trip';

  @override
  String get tripSettingsInformation => 'Information';

  @override
  String get tripSettingsInformationSubtitle => 'Name, destination, dates and trip details';

  @override
  String get tripSettingsTravellers => 'Travellers';

  @override
  String get tripSettingsTravellersSubtitle => 'Manage travellers, invitations and roles';

  @override
  String get tripSettingsPrivacy => 'Privacy and sharing';

  @override
  String get tripSettingsPrivacySubtitle => 'Manage trip visibility and sharing';

  @override
  String get tripSettingsManagement => 'Trip management';

  @override
  String get tripSettingsManagementSubtitle => 'Trip status, archiving, duplication and deletion';

  @override
  String get tripSettingsInformationShort => 'Name, dates, destination, cover';

  @override
  String get tripSettingsTravellersShort => 'People, invites and roles';

  @override
  String get tripSettingsPrivacyShort => 'Access, invite link, archive';

  @override
  String get tripSettingsManagementShort => 'Status, archive, duplicate, delete';

  @override
  String get tripPrivacyIntro => 'Control access, invitations and sharing for this trip.';

  @override
  String get tripPrivacyAccess => 'Trip access';

  @override
  String get tripPrivacyInviteLink => 'Invitation link';

  @override
  String get tripPrivacyTravellers => 'Travellers';

  @override
  String get tripPrivacyTravellersSubtitle => 'View and manage trip participants';

  @override
  String get tripPrivacyRoles => 'Roles and permissions';

  @override
  String get tripManagementLoadError => 'Unable to load trip management information.';

  @override
  String get tripManagementDuplicate => 'Duplicate trip';

  @override
  String get tripManagementDuplicateSubtitle => 'Copies name, dates, destination and bucket list';

  @override
  String get tripManagementDelete => 'Delete trip';

  @override
  String get tripManagementDeleteSubtitle => 'Permanently delete the trip data from Amaterasu; personal cloud files remain untouched';

  @override
  String get tripMapTitle => 'Map';

  @override
  String get tripExpensesTitle => 'Expenses';

  @override
  String get tripTravellersTitle => 'Travellers';

  @override
  String get tripTravellersSubtitle => 'View the people taking part in the trip';

  @override
  String get tripMapSubtitle => 'View and organise places for your trip';

  @override
  String get tripExpensesSubtitle => 'Manage expenses, splits and reimbursements';

  @override
  String get tripOverviewNotFound => 'Trip not found';

  @override
  String get tripOverviewError => 'Unable to load the trip';

  @override
  String get tripCoverRemoveError => 'The cover could not be removed.';

  @override
  String get tripCoverCamera => 'Take a photo';

  @override
  String get tripCoverTitle => 'Trip cover';

  @override
  String get tripCoverAdd => 'Add cover';

  @override
  String get tripCoverRemoved => 'Cover removed';

  @override
  String get tripCoverUpdated => 'Cover updated';

  @override
  String get tripCoverGallery => 'Choose from gallery';

  @override
  String get tripCoverPickerError => 'The cover could not be selected.';

  @override
  String get tripCoverUploadError => 'The cover could not be uploaded.';

  @override
  String get tripCoverSubtitle => 'Choose the image that represents your trip';

  @override
  String get tripCoverChange => 'Change cover';

  @override
  String get tripCoverRemove => 'Remove cover';

  @override
  String get destinationPickerTitle => 'Choose destination';

  @override
  String get destinationPickerSearchHint => 'Search for a country or city...';

  @override
  String get destinationPickerMapLabel => 'WORLD MAP';

  @override
  String get destinationPickerConfirm => 'CONFIRM';

  @override
  String get destinationPickerNoResults => 'No destinations found';

  @override
  String get destinationGenericError => 'The search could not be completed. Please try again.';

  @override
  String get destinationMapResolving => 'Identifying location...';

  @override
  String get destinationMapNoPlace => 'No geographic location was found at this point.';

  @override
  String get destinationMapTapToExplore => 'Tap the map to explore';

  @override
  String get destinationMapTwoFingers => 'Use two fingers to explore';

  @override
  String get createTripCurrencyNoResults => 'No currencies found';

  @override
  String get createTripCurrencySearchHint => 'Search currency...';

  @override
  String get tripCloudTitle => 'Trip storage';

  @override
  String get tripCloudHeading => 'Where would you like to keep your memories?';

  @override
  String get tripCloudDescription => 'Connect your cloud service. Amaterasu will create the trip folder inside the main folder you choose.';

  @override
  String get tripCloudGoogleDrive => 'Google Drive';

  @override
  String get tripCloudGoogleDriveSubtitle => 'Connect Drive and choose the main folder';

  @override
  String get tripCloudOneDrive => 'OneDrive';

  @override
  String get tripCloudDropbox => 'Dropbox';

  @override
  String get tripCloudProviderComingSoon => 'Setup coming soon';

  @override
  String get tripCloudPrivacyNote => 'Amaterasu will only request access required for files and folders used with the app.';

  @override
  String get tripCloudGoogleDriveLocationTitle => 'Where should the archive be created?';

  @override
  String get tripCloudGoogleDriveLocationDescription => 'Choose My Drive or a specific folder. The trip folder will only be created when you create the trip.';

  @override
  String get tripCloudGoogleDriveRoot => 'My Drive';

  @override
  String get tripCloudGoogleDriveRootSubtitle => 'Create the trip folder directly in your Drive';

  @override
  String get tripCloudGoogleDriveChooseFolder => 'Choose a folder';

  @override
  String get tripCloudGoogleDriveChooseFolderSubtitle => 'Open Google Drive and select the parent folder';

  @override
  String get tripCloudGoogleDriveError => 'Google Drive could not be configured. Please try again.';

  @override
  String get createTripCreationError => 'The trip could not be created. Please try again.';

  @override
  String get tripManagementDeleteTitle => 'Delete trip?';

  @override
  String get tripManagementDeleteConfirm => 'Delete trip';

  @override
  String get tripManagementCancel => 'Cancel';

  @override
  String get tripManagementOperationError => 'The operation failed. Please try again.';

  @override
  String get tripInformationSectionTitle => 'Trip information';

  @override
  String get tripInformationName => 'Name';

  @override
  String get tripInformationDestination => 'Destination';

  @override
  String get tripInformationStartDate => 'Departure date';

  @override
  String get tripInformationEndDate => 'Return date';

  @override
  String get tripInformationDescription => 'Description';

  @override
  String get tripInformationDescriptionEmpty => 'Add a description';

  @override
  String get tripInformationCurrency => 'Main currency';

  @override
  String get tripInformationSave => 'Save';

  @override
  String get tripInformationCancel => 'Cancel';

  @override
  String get tripInformationUpdated => 'Trip information updated.';

  @override
  String get tripInformationUpdateError => 'Unable to update the trip information.';

  @override
  String get tripInviteAppBarTitle => 'Trip invitation';

  @override
  String get tripInviteHeading => 'You\'ve been invited to a trip';

  @override
  String get tripInviteInvited => 'You are invited';

  @override
  String get tripInviteHikari => 'Come in and you will find the group’s itinerary, stays and bucket list.';

  @override
  String get tripInviteJoin => 'Ask to join';

  @override
  String get tripInviteOnlyUsername => 'The others will only see your username.';

  @override
  String get tripInviteUnavailableTitle => 'Invitation unavailable';

  @override
  String get tripInviteUnavailableBody => 'The link may be invalid, revoked or replaced by a newer invitation.';

  @override
  String get tripInviteRetry => 'Try again';

  @override
  String tripCreatedInviteShareSubject(String tripName) {
    return 'Invitation to $tripName';
  }

  @override
  String tripCreatedInviteShareText(String tripName, String link) {
    return 'Join the trip $tripName on Amaterasu Trip.\nOpen this invitation:\n$link';
  }

  @override
  String get tripCreatedInviteError => 'The invitation could not be prepared. Please try again.';

  @override
  String get tripTravellersSettingsIntro => 'Manage trip participants, invitations and profiles.';

  @override
  String get tripTravellersInvite => 'Invite traveller';

  @override
  String get tripTravellersInviteSubtitle => 'Copy or share the link: whoever opens it asks to join';

  @override
  String get tripTravellersParticipants => 'Participants';

  @override
  String tripTravellersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in the trip',
      one: '1 in the trip',
    );
    return '$_temp0';
  }

  @override
  String get tripTravellersEmpty => 'There are no participants in this trip yet.';

  @override
  String get tripTravellersLoadError => 'Unable to load trip participants.';

  @override
  String get tripTravellersOwnerRole => 'Organiser';

  @override
  String get tripTravellersTravelerRole => 'Can edit';

  @override
  String get tripTravellersYou => 'You';

  @override
  String get tripTravellersOwnerName => 'Organizer';

  @override
  String get tripTravellersTravelerName => 'Traveler';

  @override
  String tripTravellersRoleYou(String role) {
    return '$role · you';
  }

  @override
  String get tripTravellersSensitiveDataNotice => 'The trip profile contains organisational information, such as Internet connectivity and baggage preferences. Answers are visible to trip participants and can be updated by the person they belong to.';

  @override
  String get tripTravellersCopyInvite => 'Copy invitation link';

  @override
  String get tripTravellersShareInvite => 'Share invitation';

  @override
  String get tripTravellersRegenerateInvite => 'Regenerate invitation link';

  @override
  String get tripTravellersRevokeInvite => 'Revoke invitation link';

  @override
  String get tripTravellersInviteCopied => 'Invitation link copied.';

  @override
  String get tripTravellersInviteRegenerated => 'A new invitation link has been generated. The previous link is no longer valid.';

  @override
  String get tripTravellersInviteRevoked => 'Invitation link revoked.';

  @override
  String get tripTravellersRevokeInviteTitle => 'Revoke the invitation link?';

  @override
  String get tripTravellersRevokeInviteBody => 'Anyone with the current link will no longer be able to use it to join the trip.';

  @override
  String get tripTravellersRevoke => 'Revoke';

  @override
  String get tripTravellersCancel => 'Cancel';

  @override
  String get tripTravellersMembership => 'Membership';

  @override
  String get tripTravellersRole => 'Role';

  @override
  String get tripTravellersJoinedAt => 'Member since';

  @override
  String get tripTravellersOrganisation => 'Trip organisation';

  @override
  String get tripTravellersEsim => 'eSIM / internet connection';

  @override
  String get tripTravellersCheckedBaggage => 'Checked baggage';

  @override
  String get tripTravellersCabinBaggage => '10 kg cabin baggage';

  @override
  String get tripTravellersYes => 'Yes';

  @override
  String get tripTravellersNo => 'No';

  @override
  String get tripTravellersUnknown => 'Unavailable';

  @override
  String get tripTravellersNotProvided => 'Not provided';

  @override
  String get tripTravellersEditMyProfile => 'Edit my trip profile';

  @override
  String get tripTravellersEditProfileNote => 'This information belongs to this trip. Only you can edit your personal trip-profile information.';

  @override
  String get tripTravellersProfileUpdated => 'Trip profile updated.';

  @override
  String get tripTravellersRemove => 'Remove from trip';

  @override
  String get tripTravellersLeave => 'Leave trip';

  @override
  String get tripTravellersRemoveTitle => 'Remove traveller?';

  @override
  String tripTravellersRemoveBody(String name) {
    return '$name will lose access to the trip and to data shared with trip participants.';
  }

  @override
  String get tripTravellersRemoveConfirm => 'Remove';

  @override
  String get tripTravellersLeaveTitle => 'Leave the trip?';

  @override
  String get tripTravellersLeaveBody => 'You will lose access to the trip and to data shared with participants. You will only be able to rejoin through a new invitation.';

  @override
  String get tripTravellersLeaveConfirm => 'Leave trip';

  @override
  String get tripTravellersRemovedSuccess => 'Traveller removed from the trip.';

  @override
  String get tripTravellersRemoveError => 'Unable to complete the operation.';

  @override
  String get tripTravellersOwnerProtected => 'The organiser cannot be removed from the trip. Before leaving, they can pass the role to someone else.';

  @override
  String get tripTravellersOwnerProtectedShort => 'The organizer cannot be removed from the trip.';

  @override
  String get tripPrivacyAccessSection => 'Access and invitations';

  @override
  String get tripPrivacyAccessPrivateDetail => 'This trip is private. Only authorised trip members can access it. Amaterasu does not provide a \"public trip\" mode: the invitation link only starts the joining process and does not automatically make someone a member.';

  @override
  String get tripPrivacyInviteStatusChecking => 'Checking';

  @override
  String get tripPrivacyInviteStatusMissing => 'Not created yet';

  @override
  String get tripPrivacyInviteStatusActive => 'Active';

  @override
  String get tripPrivacyInviteStatusUnavailable => 'Status unavailable';

  @override
  String tripPrivacyInviteLinkWithStatus(String status) {
    return 'Status: $status';
  }

  @override
  String get tripPrivacyProfileSection => 'Trip profile data';

  @override
  String get tripPrivacyProfileData => 'Travellers\' trip profiles';

  @override
  String get tripPrivacyProfileDataSubtitle => 'Travellers\' organisational information';

  @override
  String get tripPrivacyRolesSection => 'Roles and permissions';

  @override
  String tripPrivacyRolesCurrentAllowed(String role) {
    return 'Your role is $role.';
  }

  @override
  String tripPrivacyRolesCurrentReadOnly(String role) {
    return 'Your role is $role. Only the organiser changes roles.';
  }

  @override
  String get tripPrivacyExternalSection => 'External sharing';

  @override
  String get tripPrivacyExternalArchive => 'External cloud archive';

  @override
  String get tripPrivacyExternalArchiveNone => 'No external cloud archive is currently linked to this trip.';

  @override
  String tripPrivacyExternalArchiveConnected(String provider) {
    return '$provider is linked to this trip.';
  }

  @override
  String get tripPrivacyExternalControl => 'Amaterasu invitation links and the cloud archive are separate. Files, available storage and Google Drive, OneDrive or Dropbox permissions remain under the control of the external provider account and are not made public by Amaterasu.';

  @override
  String get tripPrivacyAccessDenied => 'You do not have access to this trip\'s privacy and sharing settings.';

  @override
  String get tripPrivacyLoadError => 'Unable to load privacy and sharing settings.';

  @override
  String get tripManagementFinalStatusSection => 'Trip status';

  @override
  String get tripManagementFinalTripStatus => 'Status';

  @override
  String get tripManagementFinalStatusActive => 'Active';

  @override
  String get tripManagementFinalStatusClosed => 'Archived';

  @override
  String get tripManagementFinalStatusActiveBody => 'The trip is active and appears normally among current or upcoming trips.';

  @override
  String get tripManagementFinalStatusClosedBody => 'The trip is archived, but remains fully viewable and editable.';

  @override
  String get tripManagementFinalArchiveAction => 'Archive trip';

  @override
  String get tripManagementFinalArchiveActionSubtitle => 'Move the trip to archived trips without preventing viewing or editing';

  @override
  String get tripManagementFinalReactivateAction => 'Reactivate trip';

  @override
  String get tripManagementFinalReactivateActionSubtitle => 'Return the trip to active status';

  @override
  String get tripManagementFinalArchiveConfirmTitle => 'Archive this trip?';

  @override
  String get tripManagementFinalArchiveConfirmBody => 'The trip will be marked as archived. All data will remain available and you will still be able to view and edit it.';

  @override
  String get tripManagementFinalArchiveConfirmAction => 'Archive';

  @override
  String get tripManagementFinalReactivateConfirmTitle => 'Reactivate this trip?';

  @override
  String get tripManagementFinalReactivateConfirmBody => 'The trip will return to active status without losing or changing any content.';

  @override
  String get tripManagementFinalReactivateConfirmAction => 'Reactivate';

  @override
  String get tripManagementFinalStatusUpdated => 'Trip status updated';

  @override
  String get tripManagementFinalOperationsSection => 'Operations';

  @override
  String get tripManagementFinalDuplicateConfirmTitle => 'Duplicate this trip?';

  @override
  String get tripManagementFinalDuplicateConfirmBody => 'Copies name, dates, destination and bucket list. Stays, transport, bookings, itinerary, notes, checklists, memories and expenses are not copied. The person duplicating it will be the only member of the new trip.';

  @override
  String get tripManagementFinalDuplicateConfirmAction => 'Duplicate';

  @override
  String tripManagementFinalDuplicateCopyName(String name) {
    return 'Copy of $name';
  }

  @override
  String get tripManagementFinalDuplicateSuccessTitle => 'Trip duplicated';

  @override
  String tripManagementFinalDuplicateSuccessBody(String name) {
    return 'The copy \"$name\" was created successfully.';
  }

  @override
  String get tripManagementFinalDuplicateOpen => 'Open copy';

  @override
  String get tripManagementFinalStayHere => 'Stay here';

  @override
  String get tripManagementFinalDangerSection => 'Danger zone';

  @override
  String get tripManagementFinalDeleteCloudWarning => 'Deleting the trip from Amaterasu does NOT delete personal files stored in Google Drive, OneDrive or Dropbox. Those files remain under the control of the external cloud account.';

  @override
  String tripManagementFinalDeleteConfirmInstruction(String name) {
    return 'To confirm permanent deletion, type \"$name\" exactly.';
  }

  @override
  String get tripManagementFinalDeleteInputLabel => 'Trip name';

  @override
  String get tripManagementFinalAccessDenied => 'You do not have access to manage this trip.';

  @override
  String get budgetScreenTitle => 'Budget & Expenses';

  @override
  String get budgetAddExpense => 'Add expense';

  @override
  String get budgetSplitExpense => 'How the expense is split';

  @override
  String get budgetSupplierPayments => 'Who paid the supplier';

  @override
  String get budgetBalanceLoadError => 'Unable to update balances.';

  @override
  String get budgetMovementConfirmed => 'Confirmed';

  @override
  String get budgetMovementHistory => 'Reimbursement history';

  @override
  String get budgetMovementPending => 'Pending';

  @override
  String get budgetMovementRejected => 'Rejected';

  @override
  String get budgetNamesUnavailable => 'Traveler names are unavailable.';

  @override
  String get budgetNoMovements => 'No reimbursements recorded.';

  @override
  String get budgetNothingToPay => 'No reimbursements to make.';

  @override
  String get budgetNothingToReceive => 'No reimbursements to receive.';

  @override
  String get budgetOthersOweYou => 'Owed to you';

  @override
  String get budgetPendingConfirmation => 'Awaiting confirmation';

  @override
  String get budgetYouOwe => 'You owe';

  @override
  String get budgetEven => 'You are even: nothing to pay back or to receive.';

  @override
  String get budgetMyShareInfo => 'The sum of your shares in the shared expenses you take part in.';

  @override
  String get budgetGroupTotalInfo => 'The total of the shared expenses you take part in, for the whole group.';

  @override
  String get budgetIPaidInfo => 'How much you paid out of your pocket for the group.';

  @override
  String get budgetPlanGroupTitle => 'Group budget by category';

  @override
  String get budgetPlanPersonalTitle => 'My budget by category';

  @override
  String get budgetPlanEdit => 'Set';

  @override
  String get budgetPlanSave => 'Save';

  @override
  String budgetPlanTotal(String amount) {
    return 'Planned total: $amount';
  }

  @override
  String budgetPlanHint(String currency) {
    return 'Planned amounts in $currency; leave empty not to set it.';
  }

  @override
  String budgetPlanLine(String spent, String planned) {
    return 'Spent $spent of $planned';
  }

  @override
  String budgetPlanOverBy(String amount) {
    return 'Over the plan by $amount';
  }

  @override
  String budgetPlanOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories over the plan',
      one: '1 category over the plan',
    );
    return '$_temp0';
  }

  @override
  String get budgetPlanPartial => 'Partial: some amounts have no exchange rate.';

  @override
  String get budgetSplitAmounts => 'Amounts';

  @override
  String get budgetSplitPercent => 'Percentages';

  @override
  String get budgetSplitParts => 'Parts';

  @override
  String get budgetSplitPartsSuffix => 'parts';

  @override
  String get budgetSplitPercentSum => 'Percentages must add up to 100 % (up to two decimals).';

  @override
  String get budgetSplitPartsInvalid => 'Write a whole number of parts for each person (at least one part in total).';

  @override
  String get privacyExportButton => 'Download my data';

  @override
  String get privacyExpensesReportBody => 'A trip expenses report is downloaded from the trip Export.';

  @override
  String privacyExpensesReportOpen(String trip) {
    return 'Expenses report · $trip';
  }

  @override
  String get privacyExportBusy => 'Preparing the file...';

  @override
  String get privacyExportDone => 'File downloaded: keep it as a copy of your data.';

  @override
  String get privacyExportError => 'The file could not be created. Please try again.';

  @override
  String get memoryPlace => 'Place (optional)';

  @override
  String get memoryMap => 'Map of memories';

  @override
  String get authPrivacyPolicy => 'Privacy policy';

  @override
  String get shoppingMarkBought => 'Mark as bought';

  @override
  String get shoppingUnmarkBought => 'Mark as to buy';

  @override
  String get authCreateAccountButton => 'Create account';

  @override
  String get authConsent => 'I have read the privacy policy and accept the terms.';

  @override
  String get authConsentRead => 'Read the policy';

  @override
  String get authConsentMissing => 'To create the account tick \"I have read the privacy policy\".';

  @override
  String authRegisterMissing(String fields) {
    return 'Missing: $fields.';
  }

  @override
  String tripHomeReadyWhich(String label, String element) {
    return '$label: $element';
  }

  @override
  String speseRevisionIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'If nobody rejects it, it applies by itself in $days days',
      one: 'If nobody rejects it, it applies by itself in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get speseRevisionDue => '3 days have passed with no rejections: the change can be applied.';

  @override
  String get speseRevisionApply => 'Apply the change';

  @override
  String get speseRevisionApplyNow => 'Apply now';

  @override
  String get speseRevisionReject => 'Reject';

  @override
  String get exportExpensesTitle => 'Expenses report';

  @override
  String get exportExpensesBody => 'All the trip expenses with reimbursements and totals: CSV for Excel or a PDF to print. Read only.';

  @override
  String get exportPdfWithExpenses => 'Add the expenses report';

  @override
  String get speseSituationTitle => 'Your situation';

  @override
  String speseOweYou(String amount) {
    return 'You are owed $amount';
  }

  @override
  String speseYouOwe(String amount) {
    return 'You owe $amount';
  }

  @override
  String get speseEven => 'You are even';

  @override
  String get speseOweYouLabel => 'They owe you';

  @override
  String get speseYouOweLabel => 'You owe';

  @override
  String get speseContiTitle => 'Balances';

  @override
  String get speseContiSubtitle => 'Who owes whom';

  @override
  String get speseContiOpen => 'Balances';

  @override
  String speseSpentLine(String mine, String group) {
    return 'You spent $mine · group $group';
  }

  @override
  String speseSpentMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses not counted yet: their rate is missing',
      one: '1 expense not counted yet: its rate is missing',
    );
    return '$_temp0';
  }

  @override
  String get speseTitle => 'Expenses';

  @override
  String get speseShortest => 'Shortest settle-up';

  @override
  String speseShortestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reimbursements close everything',
      one: '1 reimbursement closes everything',
    );
    return '$_temp0';
  }

  @override
  String get speseShortestNone => 'No reimbursements needed';

  @override
  String get speseShortestNote => 'It is a suggestion: each reimbursement is then marked below with \"I paid\" and \"I confirm\".';

  @override
  String speseHikariShortest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'With $count refunds you are all even. I already worked out the shortest settle-up.',
      one: 'With 1 refund you are all even. I already worked out the shortest settle-up.',
    );
    return '$_temp0';
  }

  @override
  String speseDailyGroup(String value) {
    return 'Group: $value per day';
  }

  @override
  String speseDailyMine(String value) {
    return 'You: $value per day';
  }

  @override
  String speseDailyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count days',
      one: 'over 1 day',
    );
    return '$_temp0';
  }

  @override
  String get soldiMyShareGroup => 'My share in the group';

  @override
  String get soldiMyTotalCost => 'My total cost (planned expenses excluded)';

  @override
  String soldiReturned(String value) {
    return 'of which already given back $value';
  }

  @override
  String get soldiExplainTitle => 'How this number is made';

  @override
  String get soldiExplainTotal => 'Total';

  @override
  String get soldiExplainNone => 'No items.';

  @override
  String get soldiExplainUntitled => 'Untitled expense';

  @override
  String get soldiExplainHint => 'Tap to see the items';

  @override
  String get soldiClose => 'Close';

  @override
  String soldiDailyTripDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count trip days',
      one: 'over 1 trip day',
    );
    return '$_temp0';
  }

  @override
  String get speseTableDate => 'Date';

  @override
  String get speseTableStatus => 'Status';

  @override
  String get speseTablePaidBy => 'Paid by';

  @override
  String speseCardPaidBy(String category, String names) {
    return '$category · paid by $names';
  }

  @override
  String speseCardYourShare(String amount) {
    return 'your share $amount';
  }

  @override
  String get speseViewTable => 'Table view';

  @override
  String get speseViewCards => 'Card view';

  @override
  String get speseNewTitle => 'New expense';

  @override
  String get speseQuickTitle => 'Quick expense';

  @override
  String get speseStepWhat => 'How much and what';

  @override
  String get speseAmount => 'Amount';

  @override
  String get speseName => 'What you paid for';

  @override
  String get speseCurrency => 'Currency';

  @override
  String get speseCategory => 'Category';

  @override
  String get speseGroup => 'Group';

  @override
  String get speseMine => 'Only mine';

  @override
  String get speseWhoPaid => 'Who paid';

  @override
  String get speseYouPaid => 'You paid. If someone else paid, they will record it.';

  @override
  String get speseAlreadyPaid => 'Already paid';

  @override
  String get speseToPay => 'To pay';

  @override
  String get speseForeseen => 'Planned';

  @override
  String get speseHowSplit => 'How it is split';

  @override
  String get speseSplitEqual => 'Equal';

  @override
  String get speseSplitAmounts => 'Amounts';

  @override
  String get speseSplitPercent => '%';

  @override
  String get speseSplitParts => 'Parts';

  @override
  String get speseWhoTakesPart => 'Who takes part';

  @override
  String speseShareOf(String amount) {
    return 'Share: $amount';
  }

  @override
  String get speseCheck => 'Check and save';

  @override
  String get speseReceipt => 'Attach receipt (link to the trip Drive folder, optional)';

  @override
  String get speseQuickHint => 'Split equally among everyone; complete the rest later.';

  @override
  String get speseErrorAmount => 'Write a valid amount.';

  @override
  String get speseErrorName => 'Write what you paid for.';

  @override
  String get speseErrorPeople => 'Choose at least one person.';

  @override
  String get speseErrorSplit => 'The shares do not add up to the total.';

  @override
  String get speseSaveError => 'The expense could not be saved. Try again.';

  @override
  String get speseSaved => 'Expense saved!';

  @override
  String get dataOnDevice => 'On this device';

  @override
  String get dataClearCache => 'Clear cache';

  @override
  String get dataClearCacheSubtitle => 'Photos and maps saved on this device. Your data stays on the server.';

  @override
  String get dataClearCacheOfflineSubtitle => 'Photos, maps and the copy of your trips on this device. Your data stays on the server.';

  @override
  String get dataClearCacheConfirmTitle => 'Clear the cache?';

  @override
  String get dataClearCacheConfirmBody => 'Photos, maps and the copy of your trips on this device are erased, then the page reloads. Your data stays on the server.';

  @override
  String get dataClearCacheConfirm => 'Clear';

  @override
  String get dataOfflineTrips => 'Trips on this device';

  @override
  String get dataOfflineNotDownloaded => 'Not downloaded';

  @override
  String dataOfflineDownloaded(String size, String date) {
    return 'On this device · $size · $date';
  }

  @override
  String get dataOfflineDownload => 'Download to use offline';

  @override
  String get dataOfflineRemove => 'Remove from device';

  @override
  String dataOfflineDone(String trip) {
    return '$trip is on this device.';
  }

  @override
  String get dataOfflineFailed => 'I could not download it. Try again with a connection.';

  @override
  String get dataOfflineRemoveTitle => 'Remove the trip from this device?';

  @override
  String get dataOfflineRemoveBody => 'The copy on this device is erased and the page reloads. The other downloaded trips download again by themselves.';

  @override
  String get dataOfflineLimits => 'Offline, downloaded trips can be viewed while the page stays open; changes are sent when the connection is back, expenses need a connection. Google Maps and place photos do not work offline.';

  @override
  String get dataOfflineSpace => 'Space used';

  @override
  String dataOfflineSpaceValue(String size) {
    return '$size used by Amaterasu Trip on this device';
  }

  @override
  String get dataOfflineSpaceUnknown => 'This browser does not say';

  @override
  String get dataCacheCleared => 'Cache cleared.';

  @override
  String get sectionsInfoPanelEmpty => 'Tap a card: its details appear here.';

  @override
  String get sectionsInfoPanelHikari => 'Tap an item to see its details.';

  @override
  String get sectionsDetailEdit => 'Edit';

  @override
  String get cropTitle => 'Adjust the photo';

  @override
  String get cropCover => 'Cover 16:9';

  @override
  String get cropSquare => 'Square';

  @override
  String get cropFree => 'Free';

  @override
  String get cropRotate => 'Rotate';

  @override
  String get cropUse => 'Use';

  @override
  String get cropHint => 'Drag to move · pinch or use the wheel to zoom';

  @override
  String get cropError => 'The photo could not be cropped.';

  @override
  String get restaurantPriceCheap => 'Cheap';

  @override
  String get restaurantPriceMedium => 'Medium';

  @override
  String get restaurantPriceMediumHigh => 'Medium-high';

  @override
  String get restaurantPriceHigh => 'High';

  @override
  String get tripNavToday => 'Today';

  @override
  String get tripNavMap => 'Map';

  @override
  String get tripNavQuick => 'Quick add';

  @override
  String get tripNavSummary => 'Summary';

  @override
  String get tripNavMemories => 'Memories';

  @override
  String get tripNavAccounts => 'Balances';

  @override
  String get tripQuickTitle => 'Quick add';

  @override
  String get tripQuickExpense => 'Expense';

  @override
  String get tripQuickExpenseHint => 'Opens the trip expenses';

  @override
  String get tripQuickNote => 'Note';

  @override
  String get tripQuickNoteHint => 'Opens the trip notes';

  @override
  String get tripQuickSubtitle => 'Only what you need on the go, with one tap.';

  @override
  String get tripQuickFastExpense => 'Quick expense';

  @override
  String get tripQuickFastExpenseHint => 'Amount and who paid, the rest later';

  @override
  String get tripQuickDayNote => 'Note of the day';

  @override
  String get tripQuickDayNoteHint => 'Two lines in the diary';

  @override
  String get tripQuickPlace => 'Place found now';

  @override
  String get tripQuickPlaceHint => 'Save it in Saved places';

  @override
  String get tripQuickDone => 'Mark done';

  @override
  String get tripQuickDoneHint => 'Tick the current stop';

  @override
  String get tripQuickPhoto => 'Photos in Memories';

  @override
  String get tripQuickPhotoHint => 'Opens the shared folder';

  @override
  String get tripQuickClose => 'Close';

  @override
  String get tripMoreGroupOrganize => 'Organise';

  @override
  String get tripMoreGroupTools => 'Tools';

  @override
  String get tripMoreGroupTrip => 'Trip';

  @override
  String get tripTravellerQuizSaveError => 'Unable to save. Please try again.';

  @override
  String get tripTravellerQuizUnsavedTitle => 'Unsaved changes';

  @override
  String get tripTravellerQuizUnsavedBody => 'Leave without saving your answers?';

  @override
  String get tripTravellerQuizStay => 'Stay';

  @override
  String get tripTravellerQuizLeave => 'Leave';

  @override
  String get tripTravellerQuizYes => 'Yes';

  @override
  String get tripTravellerQuizNo => 'No';

  @override
  String get tripTravellerQuizTitle => 'My questionnaire';

  @override
  String get tripTravellerQuizLoadError => 'Unable to load trip information.';

  @override
  String get tripTravellerQuizNotMember => 'You are not an active member of this trip.';

  @override
  String get tripTravellerQuizHeading => 'Plan your journey';

  @override
  String get tripTravellerQuizIntro => 'Three simple questions to help you plan with your fellow travelers.';

  @override
  String get tripTravellerQuizQuestionInternet => 'Will you have Internet access or an eSIM?';

  @override
  String get tripTravellerQuizQuestionChecked => 'Will you bring checked baggage?';

  @override
  String get tripTravellerQuizQuestionCabin => 'Will you bring 10 kg cabin baggage?';

  @override
  String get tripTravellerQuizSaving => 'Saving...';

  @override
  String get tripTravellerQuizSave => 'Save and exit';

  @override
  String get tripTravellerQuizBack => 'Back';

  @override
  String get uiShowPassword => 'Show password';

  @override
  String get uiHidePassword => 'Hide password';

  @override
  String get uiClear => 'Clear';

  @override
  String get bucketGroupTitle => 'From the bucket list';

  @override
  String get bucketGroupHint => 'Bucket list ideas that fit this section: turn them into items to add details. The idea stays as it is.';

  @override
  String get bucketTransform => 'Turn into...';

  @override
  String get bucketTransformRestaurant => 'Turn into a restaurant';

  @override
  String get bucketTransformPlace => 'Turn into a place';

  @override
  String get bucketInRestaurants => 'Already in Restaurants';

  @override
  String get bucketInPlaces => 'Already in Saved places';

  @override
  String get bucketGoTo => 'Go to...';

  @override
  String get checklistAddToShopping => 'Add to Shopping';

  @override
  String get checklistInShopping => 'In Shopping';

  @override
  String get mascotTipOk => 'Got it';

  @override
  String get mapProblemKey => 'The map does not open: Google did not accept the request from this address. The rest of the trip works; Directions still opens Google Maps.';

  @override
  String get mapProblemLoad => 'The map did not load. Check your connection and tap Retry.';

  @override
  String votoSemantics(String level) {
    return 'Priority $level';
  }

  @override
  String get listSlowLoading => 'This is taking longer than usual. Check your connection: the list will arrive as soon as possible.';

  @override
  String get welcomeTitle1 => 'Hi, I am Hikari';

  @override
  String get welcomeBody1 => 'I will keep you company on your trip: here you write, organise and find everything in one place.';

  @override
  String get welcomeTitle2 => 'First, create the trip';

  @override
  String get welcomeBody2 => 'In Trips tap \"New trip\": name, dates and destination. You can add the rest whenever you like.';

  @override
  String get welcomeTitle3 => 'Before, During, After';

  @override
  String get welcomeBody3 => 'The trip Home changes with the dates: before it helps you get ready, during it shows the day, after it gathers your memories.';

  @override
  String get welcomeTitle4 => 'Expenses and Balances';

  @override
  String get welcomeBody4 => 'Note group and personal expenses. In Balances you see who owes whom and record the reimbursements.';

  @override
  String get welcomeTitle5 => 'All set';

  @override
  String get welcomeBody5 => 'If you have a doubt, Support has the frequently asked questions. Have a good trip!';

  @override
  String get welcomeNext => 'Next';

  @override
  String get welcomeStart => 'Start';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String welcomeStep(int step, int total) {
    return '$step of $total';
  }

  @override
  String get tipHome => 'Here you find the trip in progress or the next one, with what you need today. Tap a card to enter the trip.';

  @override
  String get tipTrips => 'All your trips, split into in progress, upcoming and past. With New trip you create one in four steps.';

  @override
  String get tipSettings => 'Here you choose language, appearance and accessibility, and manage your account and privacy.';

  @override
  String get tipTrip => 'The trip Home changes with the dates: before it helps you prepare, during it shows the day, after it lets you look back.';

  @override
  String get tipItinerary => 'The trip day by day. Add stops from the other sections or write new ones, then put them in the right order.';

  @override
  String get tipBucketList => 'The group\'s ideas: the people travelling with you can vote on them and the best ones go into the itinerary.';

  @override
  String get tipMore => 'All the sections of the trip in one place: organise, tools and settings.';

  @override
  String get tipMap => 'All the places of the trip on a map. Tap a pin for the details and the directions, which open in Google Maps.';

  @override
  String get tipExpenses => 'Write down who paid for what: the app does the maths and tells you who owes whom, with as few refunds as possible.';

  @override
  String get tipRestaurants => 'The places to eat, with opening hours and bookings. One tap and they go into the itinerary.';

  @override
  String get tipHotels => 'The stays of the trip, with check-in and check-out dates and the linked expense.';

  @override
  String get tipShopping => 'The things to buy. When you mark one as bought you can add the expense right away.';

  @override
  String get tipConvert => 'Convert amounts between your currency and the local one, with the most common values ready.';

  @override
  String get tipWeather => 'The weather for the days of the trip, with the hours of the day.';

  @override
  String get tipCountryInfo => 'Useful information about the country, grouped by topic.';

  @override
  String get tipSearch => 'Search the whole trip: notes, places, bookings, expenses and more.';

  @override
  String get tipExport => 'Prepare the trip PDF, the calendar file or the expense report. You choose what goes in.';

  @override
  String get tipCalendar => 'Add the trip dates to your calendar, choosing which categories to bring.';

  @override
  String get tipStats => 'The trip in numbers: days, places, kilometres on foot and a summary of the expenses.';

  @override
  String get tipAudit => 'Who did what in the trip, day by day.';

  @override
  String get tipChecklists => 'Lists to tick off, like the suitcase. You can start from a template.';

  @override
  String get tipTransport => 'Flights, trains and transfers, with times and seats. Each leg can go into the itinerary.';

  @override
  String get tipBookings => 'Bookings with their codes. Paste a confirmation and the details fill in by themselves.';

  @override
  String get tipSavedPlaces => 'The collection of places that caught your eye: decide later whether to put them in the itinerary.';

  @override
  String get tipMemories => 'The trip diary: write how the day went and link the photos.';

  @override
  String get tipNotes => 'The trip notes. With the + choose an empty note or start from a template.';

  @override
  String get appearanceHikariTips => 'Hikari\'s tips';

  @override
  String get appearanceHikariTipsSummary => 'Short tips, shown once';

  @override
  String get appearanceHikariTipsReset => 'Reset the tips';

  @override
  String get appearanceHikariTipsResetDone => 'Tips reset';

  @override
  String get mascotLabel => 'Hikari';

  @override
  String get mascotNext => 'Next';

  @override
  String uiErrorCode(String code) {
    return 'Code: $code';
  }

  @override
  String get uiErrorRetry => 'Try again';

  @override
  String get uiErrorDetails => 'Details';

  @override
  String get tripsLoadFailed => 'I can\'t load your trips. Please try again shortly.';

  @override
  String get updateNoticeTitle => 'New version available';

  @override
  String get updateNoticeBody => 'A newer version of Amaterasu Trip is out. Reload the page to use it: everything you saved stays as it is.';

  @override
  String get updateNoticeReload => 'Reload';

  @override
  String get updateNoticeLater => 'Later';

  @override
  String get budgetYourBalance => 'Your finances';

  @override
  String get budgetRevisionApprove => 'Approve';

  @override
  String get budgetRevisionApproved => 'Approved';

  @override
  String get budgetRevisionCancel => 'Cancel';

  @override
  String get budgetRevisionEdit => 'Edit expense';

  @override
  String get budgetRevisionInfo => 'Financial changes must be approved by affected travelers before taking effect.';

  @override
  String get budgetRevisionInvalid => 'Check amounts, shares and payment status for consistency.';

  @override
  String get budgetRevisionLoadError => 'Unable to load proposed changes.';

  @override
  String get budgetRevisionLocked => 'This expense has recorded reimbursements. Financial revisions are locked to preserve history.';

  @override
  String get budgetRevisionOutstanding => 'Outstanding';

  @override
  String get budgetRevisionPaid => 'Paid';

  @override
  String get budgetRevisionPaymentStatus => 'Supplier payment status';

  @override
  String get budgetRevisionPending => 'Change awaiting approval';

  @override
  String get budgetRevisionPlanned => 'Planned';

  @override
  String get budgetRevisionPropose => 'Propose changes';

  @override
  String get budgetRevisionReject => 'Reject';

  @override
  String get budgetRevisionSection => 'Changes and approvals';

  @override
  String get budgetRevisionSent => 'Request recorded. The status will update after approval.';

  @override
  String get budgetRevisionShares => 'Individual shares';

  @override
  String get budgetRevisionTotal => 'Total amount';

  @override
  String get budgetRevisionWaiting => 'Waiting';

  @override
  String get budgetMultiPayerHeading => 'Who actually paid the supplier';

  @override
  String get budgetMultiPayerApproval => 'Every affected traveler, including each named payer, must approve the change.';

  @override
  String get b6Group => 'Group expenses';

  @override
  String get b6Personal => 'My personal expenses';

  @override
  String get b6GroupByCategory => 'Group expenses by category';

  @override
  String get b6PersonalByCategory => 'My expenses by category';

  @override
  String get b6Category => 'Category';

  @override
  String get b6CreateCategory => 'New category';

  @override
  String get b6EditCategory => 'Edit category';

  @override
  String get b6CategoryName => 'Category name';

  @override
  String get b6LoadingError => 'Unable to load summary.';

  @override
  String get b6PersonalTotal => 'My expense total';

  @override
  String get b6GroupTotal => 'Group total';

  @override
  String get b6PartialTotal => 'Partial total: some currencies are unavailable.';

  @override
  String get b6ExpenseCount => 'Expense count';

  @override
  String get b6MyShare => 'My share';

  @override
  String get b6LatestExpense => 'Latest expense';

  @override
  String get b6PaidToSuppliers => 'Paid to suppliers';

  @override
  String get b6OutstandingSuppliers => 'Still to pay';

  @override
  String get b6NoExpenses => 'No expenses available for the chart.';

  @override
  String get b6RateSource => 'FX observations and sources:';

  @override
  String b6RateSourceCount(int count) {
    return 'Source and date of the applied rates ($count): tap to see them';
  }

  @override
  String get b6RateDoesNotChangeDebts => 'FX is for information only: shares, debts and repayments remain in the original currency.';

  @override
  String get b6MissingRate => 'Exchange rate unavailable. Amounts excluded, no invented values:';

  @override
  String get b6ExcludedCount => 'expenses not converted.';

  @override
  String get b6ManualRate => 'Correct rate manually';

  @override
  String get b6RateValue => 'Rate (target units per 1 original unit)';

  @override
  String get b6RateReason => 'Reason for correction (required)';

  @override
  String get b6InvalidRate => 'Enter a positive rate and a reason.';

  @override
  String get b6Cancel => 'Cancel';

  @override
  String get b6Save => 'Save';

  @override
  String get b86FormerTraveler => 'Former traveler';

  @override
  String get b86ReadOnlyFormer => 'Former traveler: this debt is read-only';

  @override
  String get b86CloseDebt => 'Close debt';

  @override
  String get b86CloseDebtTitle => 'Close a former traveler\'s debt';

  @override
  String get b86CloseDebtExplain => 'The original debt stays in the history. Who closed it, when and why will be recorded.';

  @override
  String get b86CloseDebtReason => 'Reason (required)';

  @override
  String get b86CloseDebtInvalid => 'Write a reason of at least 3 characters.';

  @override
  String get b86Closed => 'Closed (former traveler)';

  @override
  String b86ClosedBy(String name) {
    return 'Closed by $name';
  }

  @override
  String b86Reason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get b86ExpenseHistory => 'Expense history';

  @override
  String get b86HistoryEmpty => 'No operations recorded.';

  @override
  String get b86HistoryError => 'Unable to load the history.';

  @override
  String get b86HistoryVisibility => 'Only travelers who take part in an expense see its operations. Private expenses are visible only to you.';

  @override
  String b86EvCreated(String actor) {
    return '$actor created the expense';
  }

  @override
  String b86EvRevised(String actor, String version) {
    return '$actor applied revision #$version';
  }

  @override
  String b86EvRefundRequested(String actor, String other) {
    return '$actor reported a reimbursement to $other';
  }

  @override
  String b86EvRefundConfirmed(String actor, String other) {
    return '$actor confirmed the reimbursement from $other';
  }

  @override
  String b86EvRefundRejected(String actor, String other) {
    return '$actor rejected the reimbursement from $other';
  }

  @override
  String b86EvDebtClosed(String actor, String other) {
    return '$actor closed the debt of $other';
  }

  @override
  String b86EvCancelRequested(String actor) {
    return '$actor asked to cancel the expense';
  }

  @override
  String b86EvCancelApproved(String actor) {
    return '$actor approved the cancellation';
  }

  @override
  String b86EvCancelRejected(String actor) {
    return '$actor rejected the cancellation';
  }

  @override
  String b86EvCancelled(String actor) {
    return 'Expense cancelled by $actor';
  }

  @override
  String b86EvRateChanged(String actor, String rate) {
    return '$actor corrected the exchange rate ($rate)';
  }

  @override
  String get b86EvUnknown => 'Operation recorded';

  @override
  String get b86PrivateTag => 'Private';

  @override
  String get b86UnknownTime => 'Date unavailable';

  @override
  String get b85CategoryChart => 'Breakdown by category';

  @override
  String get b85TrendChart => 'Spending over time';

  @override
  String get b85TrendByDay => 'Total per day';

  @override
  String get b85TrendByMonth => 'Total per month';

  @override
  String get b85ChartsExcludeMissingRates => 'Charts do not include expenses without an exchange rate.';

  @override
  String b85ChartSemantics(String description) {
    return 'Chart: $description';
  }

  @override
  String get btAmountOriginal => 'Original';

  @override
  String get btAmountAutomaticExchangeRate => 'Automatic exchange rate';

  @override
  String get btAmountEstimatedExchangeRate => 'Estimated rate';

  @override
  String get btAmountEstimatedInfo => 'The expense is in a future date: the latest available rate is used. When the date arrives, the rate of that day is locked.';

  @override
  String get budgetKindPersonal => 'Personal';

  @override
  String get budgetKindGroup => 'Group';

  @override
  String get sectionsExpensePersonalCreated => 'Personal expense created and linked (only you can see it).';

  @override
  String get sectionsExpensePickAnyTitle => 'Choose an expense';

  @override
  String get sectionsExpensePersonalLinked => 'Personal expense linked (only you can see it).';

  @override
  String sectionsExpensePersonalTitle(String title) {
    return 'Personal expense: $title';
  }

  @override
  String get btAmountConverting => 'Converting';

  @override
  String get btAmountExchangeRateUnavailable => 'Exchange rate unavailable';

  @override
  String get btDashMyAdvances => 'I paid';

  @override
  String get btCatAccommodation => 'Accommodation';

  @override
  String get btCatFoodDrinks => 'Food & drinks';

  @override
  String get btCatTransport => 'Transport';

  @override
  String get btCatActivities => 'Activities';

  @override
  String get btCatOther => 'Other';

  @override
  String get btHistHistoryUnavailable => 'History unavailable';

  @override
  String get btHistShare => 'Share';

  @override
  String get btHistAdvance => 'Advance';

  @override
  String get btHistAccount => 'Account';

  @override
  String get btHistRevision => 'Revision';

  @override
  String get btMethodsCash => 'Cash';

  @override
  String get btMethodsCard => 'Card';

  @override
  String get btMethodsBankTransfer => 'Bank transfer';

  @override
  String get btMethodsOther => 'Other';

  @override
  String get btMethodsPaymentMethods => 'Payment methods';

  @override
  String get btMethodsRecordHowYouPaid => 'Record how you paid, using multiple methods if needed.';

  @override
  String get btMethodsMethod => 'Method';

  @override
  String get btMethodsAmountPaid => 'Amount paid';

  @override
  String get btMethodsAccountCurrencyEG => 'Account currency (e.g. EUR)';

  @override
  String get btMethodsActualAccountDebitIf => 'Actual account debit, if known';

  @override
  String get btMethodsMethodDescription => 'Method description';

  @override
  String get btActionRemove => 'Remove';

  @override
  String get btMethodsAddMethod => 'Add method';

  @override
  String get btControlsRequestRecorded => 'Request recorded.';

  @override
  String get btControlsConfirmAction => 'Confirm action';

  @override
  String get btControlsTheExpenseWillBe => 'The expense will be cancelled only after required approvals. History is preserved.';

  @override
  String get btActionCancel => 'Cancel';

  @override
  String get btActionConfirm => 'Confirm';

  @override
  String get btControlsCancelledExpenseHistoryRetained => 'Cancelled expense · history retained';

  @override
  String get btControlsExpenseManagement => 'Expense management';

  @override
  String get btControlsCancelPersonalExpense => 'Cancel personal expense';

  @override
  String get btControlsProposeCancellation => 'Propose cancellation';

  @override
  String btControlsPendingCancellation(Object value1, Object value2) {
    return 'Pending cancellation: $value1/$value2';
  }

  @override
  String get btActionReject => 'Reject';

  @override
  String get btControlsApprove => 'Approve';

  @override
  String get btListPaid => 'Paid';

  @override
  String get btStatusPlanned => 'Planned';

  @override
  String get btStatusOutstanding => 'Outstanding';

  @override
  String get btListStatusUnavailable => 'Status unavailable';

  @override
  String get btUnableToLoadExpenses => 'Unable to load expenses.';

  @override
  String get btListNoExpensesToDisplay => 'No expenses to display.';

  @override
  String get btUntitledExpense => 'Untitled expense';

  @override
  String btListTravelers(int value1) {
    String _temp0 = intl.Intl.pluralLogic(
      value1,
      locale: localeName,
      other: '$value1 travelers',
      one: '1 traveler',
    );
    return '$_temp0';
  }

  @override
  String get btDetailsFood => 'Food';

  @override
  String get btStatusPaid => 'Paid';

  @override
  String get btDetailsUnavailable => 'Unavailable';

  @override
  String get btDetailsNoAmountsRecorded => 'No amounts recorded.';

  @override
  String get btDetailsNameUnavailable => 'Name unavailable';

  @override
  String get btDetailsLoading => 'Loading...';

  @override
  String get btDetailsExpenseDetails => 'Expense details';

  @override
  String btDetailsAdjustRate(Object originalCurrency, Object target) {
    return 'Adjust rate $originalCurrency/$target';
  }

  @override
  String get btDetailsAccount => 'Account';

  @override
  String get btDetailsNotes => 'Notes';

  @override
  String get btDetailsManageExpense => 'Manage expense';

  @override
  String get btRefundsOperationRecorded => 'Operation recorded.';

  @override
  String get btRefundsReportReimbursement => 'Report reimbursement';

  @override
  String btRefundsReimbursementTo(Object creditorName) {
    return 'Reimbursement to $creditorName';
  }

  @override
  String get btRefundsMaximumReimbursable => 'Maximum reimbursable';

  @override
  String btRefundsRecordHowYouReimbursed(Object currency) {
    return 'Record how you reimbursed in $currency. The recipient must confirm.';
  }

  @override
  String get btRefundsDeclaredTotal => 'Declared total';

  @override
  String get btRefundsAddValidMethodsThe => 'Add valid methods. The total must be positive and within the maximum.';

  @override
  String get btRefundsSubmitRequest => 'Submit request';

  @override
  String get btRefundsReimbursementMethodNotRecorded => 'Reimbursement method not recorded';

  @override
  String get btRefundsDetailsUnavailable => 'Details unavailable';

  @override
  String get btRefundsDeclaredMethods => 'Declared methods';

  @override
  String get btRefundsDebtsBetweenTravelersBecome => 'Debts between travelers become final only once the supplier has been paid.';

  @override
  String get btRefundsUnableToLoadTraveler => 'Unable to load traveler names.';

  @override
  String get btRefundsUnableToLoadReimbursements => 'Unable to load reimbursements.';

  @override
  String get btRefundsDebtsAndReimbursements => 'Debts and reimbursements';

  @override
  String get btRefundsWhoOwesMoneyCan => 'Who owes money can report a reimbursement. Who should receive it must confirm it.';

  @override
  String get btRefundsRequestsWaitingForYour => 'Requests waiting for your confirmation';

  @override
  String get btRefundsRequested => 'Requested';

  @override
  String get btRefundsDecision => 'Decision';

  @override
  String get btRefundsDecidedBy => 'Decided by';

  @override
  String get btRefundsOutstanding => 'Outstanding';

  @override
  String get btRefundsConfirmed => 'Confirmed';

  @override
  String get btRefundsPendingConfirmation => 'Pending confirmation';

  @override
  String get btRefundsReportAReimbursement => 'Report a reimbursement';

  @override
  String get btRefundsReimbursementHistory => 'Reimbursement history';

  @override
  String get btRefundsRejected => 'Rejected';

  @override
  String get btRefundsPending => 'Pending';

  @override
  String get btPersonalEn => 'en';

  @override
  String get btPersonalBudgetCurrency => 'Budget currency';

  @override
  String get btSearchCurrencies => 'Search currencies';

  @override
  String get btNoCurrenciesFound => 'No currencies found';

  @override
  String get btPersonalFirestoreDeniedTheWrite => 'Firestore denied the write. B7 rules must be deployed to the Firebase project in use.';

  @override
  String get btPersonalInvalidAmountOrCurrency => 'Invalid amount or currency.';

  @override
  String btPersonalOperationFailed(Object error) {
    return 'Operation failed: $error';
  }

  @override
  String get btPersonalMyTravelBudget => 'My travel budget';

  @override
  String get btPersonalOnlyYouCanSee => 'Only you can see this budget. Exceeding it never blocks new expenses.';

  @override
  String get btPersonalPlannedAmount => 'Planned amount';

  @override
  String get btCurrencyLabel => 'Currency';

  @override
  String get btPersonalSave => 'Save';

  @override
  String get btPersonalBudgetLoadError => 'Budget load error.';

  @override
  String get btPersonalSetAnOptionalPersonal => 'Set an optional personal budget visible only to you.';

  @override
  String get btPersonalSetBudget => 'Set budget';

  @override
  String get btPersonalUnableToLoadPersonal => 'Unable to load personal expenses.';

  @override
  String get btPersonalEditBudget => 'Edit budget';

  @override
  String get btPersonalPlannedBudget => 'Planned budget';

  @override
  String get btPersonalYourSharePaidAnd => 'My share (paid and outstanding)';

  @override
  String get btPersonalRemainingUnavailableAnAmount => 'Remaining unavailable: an amount or exchange rate is missing.';

  @override
  String get btPersonalOverBudget => 'Over budget';

  @override
  String get btPersonalRemaining => 'Remaining';

  @override
  String get btPersonalPlannedExpensesAreExcluded => 'Planned expenses are excluded. Exceeding the budget never blocks expenses.';

  @override
  String get btToolbarEn => 'en';

  @override
  String get btToolbarDisplayCurrency => 'Display currency';

  @override
  String get btToolbarAllCategories => 'All categories';

  @override
  String get btToolbarFiltersAndDisplay => 'Filters and display';

  @override
  String get btToolbarCustomizeHowYouView => 'Customize how you view expenses.';

  @override
  String get btToolbarOriginalAmountsRemainUnchanged => 'Original amounts remain unchanged.';

  @override
  String get btToolbarSortExpenses => 'Sort expenses';

  @override
  String get btToolbarNewest => 'Newest';

  @override
  String get btToolbarOldest => 'Oldest';

  @override
  String get btToolbarAmountAscending => 'Amount ascending';

  @override
  String get btToolbarAmountDescending => 'Amount descending';

  @override
  String get btCategoryLabel => 'Category';

  @override
  String get btStatusLabel => 'Status';

  @override
  String get btToolbarAllStatuses => 'All statuses';

  @override
  String get btToolbarPeriod => 'Period';

  @override
  String get btToolbarAnyTime => 'Any time';

  @override
  String get btToolbarLast30Days => 'Last 30 days';

  @override
  String get btToolbarLast90Days => 'Last 90 days';

  @override
  String get btToolbarReset => 'Reset';

  @override
  String get btToolbarApply => 'Apply';

  @override
  String get btToolbarAmountsSortedWithinEach => 'Amounts sorted within each original currency.';

  @override
  String get btCreateEn => 'en';

  @override
  String get btCreateExpenseCurrency => 'Expense currency';

  @override
  String get btCreateYou => 'You';

  @override
  String get btCreateTraveler => 'Traveler';

  @override
  String get btCreatePaymentsExceedTotal => 'Payments exceed total.';

  @override
  String get btCreateSplitPreview => 'Split preview';

  @override
  String get btCreateRecordedBy => 'Recorded by';

  @override
  String get btCreateTotal => 'Total';

  @override
  String get btCreateDeclaredPayments => 'Declared payments';

  @override
  String get btCreateRemaining => 'Remaining';

  @override
  String get btCreateCompleteTheAmountParticipants => 'Complete the amount, participants and shares to see the preview.';

  @override
  String get btCreateConfirmNewExpense => 'Confirm new expense';

  @override
  String get btCreateType => 'Type';

  @override
  String get btCreateShared => 'Shared';

  @override
  String get btCreatePersonal => 'Personal';

  @override
  String get btCreateKindAll => 'With everyone';

  @override
  String get btCreateKindSome => 'With some people';

  @override
  String get btCreateKindAdvance => 'Paid for others';

  @override
  String get btCreateTotalToSplit => 'Total to split';

  @override
  String get btCreatePerPerson => 'Per person';

  @override
  String get btCreatePricePerPerson => 'Price per person';

  @override
  String get btCreateAllTravelers => 'Everyone';

  @override
  String get btCreateLinkOptional => 'Link (optional)';

  @override
  String get btCreateLinkInvalid => 'The link must start with http:// or https://.';

  @override
  String get btDetailsSourceLinks => 'Source and link';

  @override
  String get btGoToStay => 'Go to the stay';

  @override
  String get btGoToTransport => 'Go to the transport';

  @override
  String get btGoToReservation => 'Go to the booking';

  @override
  String get btGoToRestaurant => 'Go to the restaurant';

  @override
  String get btGoToShopping => 'Go to shopping';

  @override
  String get btCreatePaymentsRecordedInThis => 'Payments recorded in this version must have been made by you.';

  @override
  String get btCreateBackToEditing => 'Back to editing';

  @override
  String get btCreateConfirmAndSave => 'Confirm and save';

  @override
  String get btCreateNewExpense => 'New expense';

  @override
  String get btCreateEssentialDetails => 'Essential details';

  @override
  String get btCreateAmountsAndTravelers => 'Amounts and travelers';

  @override
  String get btCreate1Details => '1. Details';

  @override
  String get btCreate2Amounts => '2. Amounts';

  @override
  String get btCreateEnterAnExpenseName => 'Enter an expense name.';

  @override
  String get btCreateExpenseType => 'Expense type';

  @override
  String get btCreateChooseWhoCanSee => 'Choose who can see this expense.';

  @override
  String get btCreateExpenseDetails => 'Expense details';

  @override
  String get btCreateExpenseName => 'Expense name';

  @override
  String get btCreateEGKyotoHotel => 'E.g. Kyoto hotel';

  @override
  String get btCreateExpenseDate => 'Expense date';

  @override
  String get btCreateNotesOptional => 'Notes (optional)';

  @override
  String get btCreateExpenseAmount => 'Expense amount';

  @override
  String get btCreateTotalAmount => 'Total amount';

  @override
  String get btCreateExpenseStatus => 'Expense status';

  @override
  String get btCreateSplitBetweenTravelers => 'Split between travelers';

  @override
  String get btCreateEqualShares => 'Equal shares';

  @override
  String get btCreateCustomShares => 'Custom shares';

  @override
  String btCreateShare(Object value1) {
    return '$value1 share';
  }

  @override
  String get btCreateHowWasItPaid => 'How was it paid?';

  @override
  String get btCreateRecordOnlyPaymentsYou => 'Record only payments you actually made.';

  @override
  String get btCreateSummary => 'Summary';

  @override
  String get btCreateBack => 'Back';

  @override
  String get btCreateContinue => 'Continue';

  @override
  String get btCreateSaveExpense => 'Save expense';

  @override
  String get btPageRefresh => 'Refresh';

  @override
  String get btPageFilters => 'Filters';

  @override
  String get btPageUnableToLoadTrip => 'Unable to load trip.';

  @override
  String get btPageTripExpenseList => 'Trip expense list';

  @override
  String get btPageShared => 'Shared';

  @override
  String get btPagePersonal => 'Personal';

  @override
  String get btPaidMarkAsPaid => 'Mark as paid';

  @override
  String btPaidIntro(String name) {
    return '$name paid you, even outside the app.';
  }

  @override
  String btPaidRemaining(String amount) {
    return 'Remaining to settle: $amount';
  }

  @override
  String btPaidAmount(String currency) {
    return 'Amount received ($currency)';
  }

  @override
  String get btPaidAmountInvalid => 'Enter an amount above zero and not above the remaining debt.';

  @override
  String get btPaidDate => 'Payment date';

  @override
  String get btPaidMethod => 'Method (optional)';

  @override
  String get btPaidMethodNone => 'Not specified';

  @override
  String get btPaidMethodOther => 'Which method?';

  @override
  String get btPaidNote => 'Note (optional)';

  @override
  String get btPaidSave => 'Record payment';

  @override
  String get btPaidPendingTitle => 'There is a pending request';

  @override
  String btPaidPendingBody(String name, String amount) {
    return '$name already reported a reimbursement of $amount. Do you want to confirm that request?';
  }

  @override
  String get btPaidConfirmPending => 'Confirm the request';

  @override
  String get btPaidRecordAnother => 'Record another payment';

  @override
  String btPaidRecordedBy(String name) {
    return 'Recorded by $name';
  }

  @override
  String btPaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String btPaidNoteText(String note) {
    return 'Note: $note';
  }

  @override
  String get btPaidVoided => 'Cancelled';

  @override
  String btPaidVoidedBy(String name) {
    return 'Cancelled by $name';
  }

  @override
  String get btPaidVoidAction => 'Cancel payment';

  @override
  String get btPaidVoidTitle => 'Cancel the recorded payment?';

  @override
  String get btPaidVoidBody => 'The payment stays in the history as cancelled and no longer counts in the remaining debt.';

  @override
  String get btPaidVoidReason => 'Reason (at least 3 characters)';

  @override
  String get btPaidAmountTooHigh => 'The amount exceeds the remaining debt: someone has just recorded another payment.';

  @override
  String get btPaidRequestExceeds => 'This request exceeds the remaining debt after the recorded payments: reject it and ask the traveler for a new request.';

  @override
  String get btPaidDebtClosed => 'The debt has been closed: the payment can no longer be cancelled.';

  @override
  String btHistPaymentDeclared(String actor, String other) {
    return '$actor recorded a payment from $other';
  }

  @override
  String btHistPaymentVoided(String actor, String other) {
    return '$actor cancelled the recorded payment from $other';
  }

  @override
  String get commonLinkInvalid => 'The link is invalid.';

  @override
  String get commonLinkOpenFailed => 'Could not open the link. You can copy it and open it in your browser.';

  @override
  String get commonUsefulLinks => 'Useful links';

  @override
  String commonLinkNumber(int number) {
    return 'Link $number';
  }

  @override
  String get commonLinkRemove => 'Remove link';

  @override
  String get commonLinkAdd => 'Add a link';

  @override
  String get tripMoreConvert => 'Convert';

  @override
  String get tripMoreConvertSubtitle => 'Currencies, units, sizes and tip';

  @override
  String get tripMoreWeather => 'Weather';

  @override
  String get tripMoreWeatherSubtitle => 'Forecast, climate, air and what to wear';

  @override
  String get convertTitle => 'Convert';

  @override
  String get convertCurrencies => 'Currencies';

  @override
  String get convertAmount => 'Amount';

  @override
  String get convertFrom => 'From';

  @override
  String get convertTo => 'To';

  @override
  String get convertSwap => 'Swap';

  @override
  String get convertUnavailable => 'Rate not available now';

  @override
  String convertRateSource(String source, String date) {
    return 'Rate $source of $date (the same as the budget)';
  }

  @override
  String convertRateEcb(Object date) {
    return 'European Central Bank rate of $date (the same as the budget)';
  }

  @override
  String get convertUnits => 'Units';

  @override
  String get convertValue => 'Value';

  @override
  String get convertShoeSizes => 'Shoe sizes';

  @override
  String get convertUsMen => 'US men';

  @override
  String get convertUsWomen => 'US women';

  @override
  String get convertSizesNote => 'Indicative table: sizes change between brands, always try them on.';

  @override
  String get convertTip => 'Tip';

  @override
  String get convertTipBill => 'Bill';

  @override
  String get convertTipPeople => 'People';

  @override
  String convertTipResult(String tip, String total, String each) {
    return 'Tip $tip · total $total · $each each';
  }

  @override
  String get convertSubtitle => 'Currencies of the trip';

  @override
  String get convertQuick => 'Quick';

  @override
  String get zoneSource => 'City data: Open-Meteo.com (CC BY 4.0)';

  @override
  String get weatherTitle => 'Weather';

  @override
  String get weatherForecast => 'Forecast';

  @override
  String weatherForecastNote(String place) {
    return '16-day forecast for $place. Trip days are marked «Trip».';
  }

  @override
  String get weatherTripFar => 'The trip is beyond the 16 days of forecast: meanwhile see the weather of these days at the destination and the typical climate of the period.';

  @override
  String get weatherTripDay => 'Trip';

  @override
  String weatherHours(String day) {
    return 'Hour by hour · $day';
  }

  @override
  String weatherRainChance(String value) {
    return '$value% rain';
  }

  @override
  String weatherSun(String sunrise, String sunset) {
    return 'Sunrise $sunrise · sunset $sunset';
  }

  @override
  String weatherWindUv(String wind, String uv) {
    return 'Wind up to $wind km/h · UV $uv';
  }

  @override
  String get weatherClimate => 'Typical climate of the period';

  @override
  String weatherClimateBody(String years, String max, String min, String precip, String rainy) {
    return 'Average of the same days in $years: highs $max°, lows $min°, $precip mm of rain a day, rainy days $rainy%.';
  }

  @override
  String get weatherClimateNone => 'Typical climate not available now.';

  @override
  String get weatherAir => 'Air and pollen';

  @override
  String weatherAirIndex(String level, String value) {
    return 'Air quality: $level (European index $value)';
  }

  @override
  String get weatherAirNone => 'Air quality not available for this day.';

  @override
  String get weatherPollenNone => 'Pollen: no data (only in Europe and in the pollen season).';

  @override
  String weatherPollenLine(String kind, String level) {
    return '$kind: $level';
  }

  @override
  String get weatherWear => 'What to wear';

  @override
  String get weatherWearNote => 'Advice from fixed rules on temperature, rain, snow, wind and UV.';

  @override
  String get weatherUnavailable => 'Weather not available now. Try again later.';

  @override
  String get weatherNoDestination => 'The trip has no destination on the map: add it in the trip settings.';

  @override
  String weatherForCity(String city) {
    return 'Forecast for $city';
  }

  @override
  String get weatherRetry => 'Try again';

  @override
  String get weatherStale => 'The weather service does not answer: you see the data of the last update.';

  @override
  String weatherUpdated(String date, String time) {
    return 'Updated on $date at $time';
  }

  @override
  String get weatherOpen3b => 'Open on 3B Meteo';

  @override
  String get weatherSource => 'Weather data: Open-Meteo.com (CC BY 4.0), summarised by day.';

  @override
  String get weatherSkyClear => 'Clear';

  @override
  String get weatherSkyPartly => 'Partly cloudy';

  @override
  String get weatherSkyCloudy => 'Cloudy';

  @override
  String get weatherSkyFog => 'Fog';

  @override
  String get weatherSkyDrizzle => 'Drizzle';

  @override
  String get weatherSkyRain => 'Rain';

  @override
  String get weatherSkySnow => 'Snow';

  @override
  String get weatherSkyStorm => 'Thunderstorm';

  @override
  String get weatherWearLight => 'Light, breathable clothes';

  @override
  String get weatherWearSunHat => 'Hat and sunscreen';

  @override
  String get weatherWearTshirt => 'T-shirt';

  @override
  String get weatherWearLightLayer => 'A light layer for the evening';

  @override
  String get weatherWearSweater => 'Sweatshirt or light jacket';

  @override
  String get weatherWearWarmCoat => 'Warm jacket';

  @override
  String get weatherWearHeavyCoat => 'Winter coat';

  @override
  String get weatherWearHatGloves => 'Beanie, scarf and gloves';

  @override
  String get weatherWearUmbrella => 'Umbrella or raincoat';

  @override
  String get weatherWearBoots => 'Waterproof shoes';

  @override
  String get weatherWearWindproof => 'Windproof jacket';

  @override
  String get weatherWearSunscreen => 'Sunscreen';

  @override
  String get weatherAirGood => 'good';

  @override
  String get weatherAirFair => 'fair';

  @override
  String get weatherAirModerate => 'moderate';

  @override
  String get weatherAirPoor => 'poor';

  @override
  String get weatherAirVeryPoor => 'very poor';

  @override
  String get weatherPollenLow => 'low';

  @override
  String get weatherPollenMedium => 'medium';

  @override
  String get weatherPollenHigh => 'high';

  @override
  String get weatherPollenAlder => 'Alder';

  @override
  String get weatherPollenBirch => 'Birch';

  @override
  String get weatherPollenGrass => 'Grass';

  @override
  String get weatherPollenMugwort => 'Mugwort';

  @override
  String get weatherPollenOlive => 'Olive';

  @override
  String get weatherPollenRagweed => 'Ragweed';

  @override
  String get countryInfoTitle => 'Country info';

  @override
  String get countryInfoVerify => 'Always check official sources before leaving: this data comes from open sources and may be incomplete or out of date.';

  @override
  String get countryInfoCountry => 'Country';

  @override
  String get countryInfoPick => 'Choose a country to see its information.';

  @override
  String get countryInfoPractical => 'Practical information';

  @override
  String get countryInfoCallingCode => 'Calling code';

  @override
  String get countryInfoEmergency => 'Emergency numbers';

  @override
  String get countryInfoUsePolice => 'police';

  @override
  String get countryInfoUseFire => 'fire brigade';

  @override
  String get countryInfoUseAmbulance => 'ambulance';

  @override
  String get countryInfoUseGeneral => 'general emergency number';

  @override
  String get countryInfoUseCoastGuard => 'coast guard';

  @override
  String get countryInfoUseDeaf => 'for deaf people';

  @override
  String get countryInfoPlugs => 'Power plugs';

  @override
  String countryInfoPlugType(String letters) {
    return 'Type $letters';
  }

  @override
  String get countryInfoVoltage => 'Voltage';

  @override
  String get countryInfoDriving => 'Driving side';

  @override
  String get countryInfoDrivingLeft => 'Drive on the left';

  @override
  String get countryInfoDrivingRight => 'Drive on the right';

  @override
  String get countryInfoTimeZones => 'Time zones';

  @override
  String countryInfoSource(String source, String licence, String date) {
    return 'Source: $source ($licence) · data of $date';
  }

  @override
  String get countryInfoOfficial => 'Official pages';

  @override
  String get countryInfoOfficialBody => 'Drinking water, health, documents, visas and entry requirements: we have no reliable open source, so we do not show them. Read them on the official page.';

  @override
  String get countryInfoViaggiareSicuri => 'Viaggiare Sicuri (Italian Foreign Ministry)';

  @override
  String get countryInfoConsulate => 'Find the consulate (Italian Foreign Ministry)';

  @override
  String get countryInfoWikidata => 'Page on Wikidata';

  @override
  String countryInfoSubtitle(String name) {
    return '$name · useful things to know';
  }

  @override
  String get countryInfoBefore => 'Before leaving';

  @override
  String get countryInfoOnSite => 'On site';

  @override
  String get countryInfoHelp => 'If you need help';

  @override
  String get tripMoreCountryInfo => 'Country info';

  @override
  String get tripMoreCountryInfoSubtitle => 'Emergencies, plugs, driving, time zones and official pages';

  @override
  String get tripMoreSearchSubtitle => 'Find an item in all the sections of the trip';

  @override
  String get tripSideBarSearch => 'Search the trip';

  @override
  String get tripSideBarSearchKey => 'Ctrl K';

  @override
  String get searchTitle => 'Search';

  @override
  String get searchSubtitle => 'In the whole trip';

  @override
  String get searchHint => 'Search stays, transport, notes…';

  @override
  String get searchStart => 'Write one or more words: I search names, texts, notes, addresses and booking codes in the trip sections. Other people\'s private notes and checklists never appear.';

  @override
  String get searchRecent => 'Recent searches';

  @override
  String get searchClearRecent => 'Clear';

  @override
  String searchEmpty(String query) {
    return 'No results for «$query».';
  }

  @override
  String searchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get searchMore => 'Show more';

  @override
  String get searchRefresh => 'Refresh';

  @override
  String get searchError => 'Search not available now.';

  @override
  String get searchRetry => 'Try again';

  @override
  String searchSectionCount(String section, int count) {
    return '$section ($count)';
  }

  @override
  String get tripSectionFocusHidden => 'The item you searched for is hidden by the active filters: change the filters to see it.';

  @override
  String get tripMoreExport => 'Export';

  @override
  String get tripMoreExportSubtitle => 'Trip calendar (.ics) and PDF';

  @override
  String get tripMoreCalendar => 'Add to calendar';

  @override
  String get tripMoreCalendarSubtitle => 'Stays, transport and bookings in your calendar';

  @override
  String get exportTitle => 'Export';

  @override
  String get exportIcs => 'Calendar (.ics)';

  @override
  String get exportIcsBody => 'Download a file to open with Google Calendar, Apple Calendar or Outlook. Times use the city time zone when you chose one, otherwise local time; stays fill the days from check-in to check-out; cancelled items are left out.';

  @override
  String get exportIcsPick => 'What to put in the calendar';

  @override
  String get exportIcsDownload => 'Download calendar';

  @override
  String exportIcsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events in the calendar',
      one: '1 event in the calendar',
    );
    return '$_temp0';
  }

  @override
  String get exportIcsEmpty => 'No item with a date in the chosen categories.';

  @override
  String get exportIcsFailed => 'Download failed: try again from the browser.';

  @override
  String get calendarIntro => 'Download the calendar file and open it with Google Calendar, Apple, Outlook or another calendar. The file does not update by itself: if the trip changes, download it again.';

  @override
  String get calendarCheckInOut => 'Check-in and check-out';

  @override
  String calendarEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: '1 event',
      zero: 'no events',
    );
    return '$_temp0';
  }

  @override
  String get calendarDownload => 'Download the calendar (.ics)';

  @override
  String get calendarOnlyYou => 'Only you download the file: no shared link is created.';

  @override
  String exportIcsCode(String code) {
    return 'Booking code: $code';
  }

  @override
  String exportIcsCheckIn(String time) {
    return 'Check-in $time';
  }

  @override
  String exportIcsCheckOut(String time) {
    return 'Check-out $time';
  }

  @override
  String get tripMoreStats => 'Statistics';

  @override
  String get tripMoreStatsSubtitle => 'Nights, places, expenses, transport and restaurants';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsNights => 'Nights';

  @override
  String get statsCities => 'Cities';

  @override
  String get statsSpent => 'Shared expenses';

  @override
  String get statsPlannedTitle => 'Planned and spent';

  @override
  String get statsPlannedStays => 'Stays';

  @override
  String get statsPlannedTransports => 'Transports';

  @override
  String get statsPlannedBookings => 'Bookings';

  @override
  String get statsPlannedRestaurants => 'Restaurants';

  @override
  String statsPlannedLine(String planned, String spent, String diff) {
    return 'Planned $planned · Spent $spent · Difference $diff';
  }

  @override
  String get statsPlannedPartial => 'Partial: some amounts have no exchange rate.';

  @override
  String get statsPlannedNote => 'Planned: expected cost of the items. Spent: total of the linked expenses. Cancelled items excluded.';

  @override
  String get budgetTrendByDay => 'By day';

  @override
  String budgetTrendPeak(String amount, String period) {
    return 'Highest: $amount ($period)';
  }

  @override
  String get budgetTrendByMonth => 'By month';

  @override
  String get statsByCategory => 'Expenses by category';

  @override
  String get statsByPerson => 'Expenses by person';

  @override
  String get statsExpensesNote => 'Shared expenses you take part in, in the trip currency, with the same rates and totals as the expenses dashboard; cancelled expenses do not count.';

  @override
  String statsPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses without a rate are not in the totals.',
      one: '1 expense without a rate is not in the totals.',
    );
    return '$_temp0';
  }

  @override
  String get statsNoExpenses => 'No shared expenses.';

  @override
  String get statsExpensesUnavailable => 'Expenses not available now: open the page again later.';

  @override
  String get statsPlaces => 'Countries and cities';

  @override
  String get statsPlacesNote => 'From the trip stays.';

  @override
  String get statsNone => 'None';

  @override
  String get statsTransports => 'Transport by type';

  @override
  String get statsFoodAndPlaces => 'Restaurants and places';

  @override
  String statsTried(int tried, int total) {
    return 'Restaurants tried: $tried of $total';
  }

  @override
  String statsRating(String value) {
    return 'Average rating: $value stars';
  }

  @override
  String statsVisited(int visited, int total) {
    return 'Places visited: $visited of $total';
  }

  @override
  String get statsError => 'Statistics not available now.';

  @override
  String get statsRetry => 'Try again';

  @override
  String get statsDays => 'Days';

  @override
  String get statsVisitedPlaces => 'Places visited';

  @override
  String get statsKm => 'between stops';

  @override
  String get statsKmPerDay => 'Distance between stops per day';

  @override
  String get statsKmNote => 'As the crow flies between the Itinerary stops: an estimate.';

  @override
  String get statsInShort => 'In short';

  @override
  String get statsSeeExpenses => 'See Expenses';

  @override
  String get exportPdf => 'Trip PDF';

  @override
  String get exportPdfBody => 'A summary to print or save as PDF: stays, transport, bookings and booked restaurants by date, with the links of the trip folder and of the memory albums. It opens in a new tab: choose «Save as PDF» when printing.';

  @override
  String get exportPdfButton => 'Open the PDF';

  @override
  String get exportPdfBlocked => 'The browser blocked the new tab: allow pop-ups for this site and try again.';

  @override
  String get exportPdfName => 'Name';

  @override
  String get exportPdfWhen => 'When';

  @override
  String get exportPdfPlace => 'Place';

  @override
  String get exportPdfCode => 'Code';

  @override
  String get exportPdfCost => 'Cost';

  @override
  String exportPdfPlanned(String amount) {
    return 'Planned $amount';
  }

  @override
  String exportPdfSpent(String amount) {
    return 'Expense $amount';
  }

  @override
  String get exportPdfTotal => 'Total';

  @override
  String get exportPdfRoute => 'Route';

  @override
  String get exportPdfDeparture => 'Departure';

  @override
  String get exportPdfArrival => 'Arrival';

  @override
  String get exportPdfFolder => 'Trip folder';

  @override
  String exportPdfGenerated(String date) {
    return 'Created on $date with Amaterasu Trip';
  }

  @override
  String get exportSubtitle => 'Choose what goes in the report';

  @override
  String get exportPackAll => 'Whole trip';

  @override
  String get exportPackExpenses => 'Expenses only';

  @override
  String get exportPackDeparture => 'For the departure';

  @override
  String get exportPartStays => 'Addresses, dates, check-in';

  @override
  String get exportPartTransports => 'Routes and times';

  @override
  String get exportPartReservations => 'Activities and tickets';

  @override
  String get exportPartRestaurants => 'Booked, by date';

  @override
  String get exportPartMemories => 'Trip folder and albums';

  @override
  String get exportPartExpenses => 'Totals, categories, who owes whom';

  @override
  String get exportCodes => 'Booking codes';

  @override
  String get exportCodesNote => 'Off by default: the PDF can be forwarded.';

  @override
  String exportPdfContains(String list) {
    return 'Contains: $list';
  }

  @override
  String exportPdfDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get tripMoreAudit => 'Audit Trail';

  @override
  String get tripMoreAuditSubtitle => 'Who changed what and when';

  @override
  String get auditTitle => 'Audit Trail';

  @override
  String get auditIntro => 'Register of the changes to the trip sections: who, what and when, with the value before and after. Only the server writes it and nobody can change or delete it. Private notes and checklists are never in it.';

  @override
  String get auditEmpty => 'No change recorded with these filters.';

  @override
  String get auditExpensesFiltersNote => 'Person, action and period do not apply to expenses: here is all the budget history you can see.';

  @override
  String get auditMore => 'Show more';

  @override
  String get auditError => 'Register not available now.';

  @override
  String get auditRetry => 'Try again';

  @override
  String auditCreate(String name) {
    return '$name created';
  }

  @override
  String auditUpdate(String name) {
    return '$name changed';
  }

  @override
  String auditDelete(String name) {
    return '$name deleted';
  }

  @override
  String get auditFilterSection => 'Section';

  @override
  String get auditFilterPerson => 'Person';

  @override
  String get auditFilterAction => 'Action';

  @override
  String get auditFilterPeriod => 'Period';

  @override
  String get auditAll => 'All';

  @override
  String get auditActionCreate => 'Creation';

  @override
  String get auditActionUpdate => 'Change';

  @override
  String get auditActionDelete => 'Deletion';

  @override
  String get auditLast7 => 'Last 7 days';

  @override
  String get auditLast30 => 'Last 30 days';

  @override
  String get auditDeletedUser => 'Deleted user';

  @override
  String get auditFormerTraveler => 'Former traveler';

  @override
  String get auditUnknownPerson => 'Unknown';

  @override
  String get auditEmptyValue => '(empty)';

  @override
  String get auditUntitled => '(untitled)';

  @override
  String get auditFieldName => 'Name';

  @override
  String get auditFieldTitle => 'Title';

  @override
  String get auditFieldText => 'Text';

  @override
  String get auditFieldStatus => 'Status';

  @override
  String get auditFieldDate => 'Date';

  @override
  String get auditFieldTime => 'Time';

  @override
  String get auditFieldNotes => 'Notes';

  @override
  String get auditFieldExpense => 'Linked expense';

  @override
  String get auditFieldItems => 'Items';

  @override
  String get auditFieldVotes => 'Votes';

  @override
  String get auditFieldBookingCode => 'Booking code';

  @override
  String get auditFieldDeparture => 'Departure';

  @override
  String get auditFieldArrival => 'Arrival';

  @override
  String get auditFieldCost => 'Expected cost';

  @override
  String get auditSubtitle => 'Who did what in the trip';

  @override
  String get auditViewAll => 'All';

  @override
  String get auditViewExpenses => 'Expenses';

  @override
  String get auditToday => 'Today';

  @override
  String get auditYesterday => 'Yesterday';

  @override
  String authGoogleErrorCode(String code) {
    return 'Google error: $code';
  }

  @override
  String get authGoogleFailed => 'Unable to sign in with Google.';

  @override
  String get accountLogoutFailed => 'Logout failed. Try again.';

  @override
  String get driveBrowserLoadError => 'Unable to load the Google Drive folders.';

  @override
  String get driveBrowserNewFolder => 'New folder';

  @override
  String get driveBrowserFolderName => 'Folder name';

  @override
  String get driveBrowserCancel => 'Cancel';

  @override
  String get driveBrowserCreate => 'Create';

  @override
  String get driveBrowserCreateError => 'Unable to create the folder.';

  @override
  String get driveBrowserTripFolderError => 'Unable to create the trip folder.';

  @override
  String get driveBrowserTitle => 'Choose where to save';

  @override
  String get driveBrowserEmpty => 'This folder is empty';

  @override
  String get driveBrowserEmptyHint => 'You can create the trip folder here or add a new folder.';

  @override
  String get driveBrowserTripFolder => 'Trip folder';

  @override
  String get driveBrowserCreating => 'Creating...';

  @override
  String get driveBrowserCreateHere => 'Create the folder here';

  @override
  String get itineraryViewTimeline => 'Timeline';

  @override
  String get itineraryViewDay => 'Day by day';

  @override
  String get itineraryViewMap => 'Map';

  @override
  String itineraryDayTitle(int number, String date) {
    return 'Day $number · $date';
  }

  @override
  String get itineraryNoZone => 'No zone';

  @override
  String get itineraryFreeDay => 'Free day';

  @override
  String get itineraryFreeItem => 'Free item';

  @override
  String itineraryActual(String text) {
    return 'Done instead: $text';
  }

  @override
  String itineraryOverlap(String first, String second) {
    return '«$first» and «$second» overlap.';
  }

  @override
  String itineraryEmptyDays(String days) {
    return 'Days without items: $days.';
  }

  @override
  String itineraryEmptyDaysShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days without items',
      one: '1 day without items',
    );
    return '$_temp0';
  }

  @override
  String itineraryLeg(String distance, String name) {
    return '$distance as the crow flies to «$name»';
  }

  @override
  String get itineraryWalk => 'Open walking route on Google Maps';

  @override
  String itineraryWalkMinutes(int minutes, String distance) {
    return '~$minutes min on foot · $distance';
  }

  @override
  String itineraryTight(int gap, int walk, String distance) {
    return 'Tight time: $gap min between the stops, on foot it takes $walk ($distance)';
  }

  @override
  String itinerarySleepAt(String name) {
    return 'Sleep at: $name';
  }

  @override
  String get itineraryTabDays => 'Days';

  @override
  String get itineraryTabLine => 'Line';

  @override
  String get itineraryTabMap => 'Map';

  @override
  String itinerarySubDays(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$name · $_temp0';
  }

  @override
  String get itinerarySubLine => 'The whole trip at a glance';

  @override
  String get itinerarySubMap => 'Map · by day and by area';

  @override
  String itineraryLineNights(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$name · $_temp0';
  }

  @override
  String get itineraryLineHint => 'Choose a day to open it.';

  @override
  String get itineraryBackToMap => 'Back to the map';

  @override
  String get itineraryLineNoStay => 'No place to stay';

  @override
  String itineraryLineInTransit(String name) {
    return 'Travelling · $name';
  }

  @override
  String get itineraryMapAll => 'All';

  @override
  String itineraryMapDaySummary(int count, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop',
    );
    return '$_temp0 · $distance';
  }

  @override
  String get itineraryMapsFailed => 'Unable to open Google Maps.';

  @override
  String get itineraryAdd => 'Add item';

  @override
  String get itineraryAddFree => 'Free item';

  @override
  String get itineraryAddFreeDay => 'Free day';

  @override
  String get itineraryAddExisting => 'From a section';

  @override
  String get itineraryBlockWhat => 'What';

  @override
  String get itineraryBlockWhen => 'When';

  @override
  String get itineraryBlockWhere => 'Where';

  @override
  String get itineraryBlockActual => 'Planned / done';

  @override
  String get itineraryFieldTitle => 'Title';

  @override
  String get itineraryFieldTime => 'Time (HH:MM, optional)';

  @override
  String get itineraryFieldZone => 'Zone';

  @override
  String get itineraryFieldNote => 'Note';

  @override
  String get itineraryFieldActual => 'Done instead (if it went differently)';

  @override
  String get itinerarySave => 'Save';

  @override
  String get itineraryCancel => 'Cancel';

  @override
  String get itineraryDelete => 'Delete';

  @override
  String get itineraryDeleteTitle => 'Delete the item?';

  @override
  String itineraryDeleteBody(String name) {
    return '«$name» leaves the itinerary; the section element stays.';
  }

  @override
  String get itineraryDeleteLegsBody => 'Every part of this transport (departure, stops and arrival) leaves the itinerary; the transport stays in its section.';

  @override
  String itineraryPartDeparture(String place) {
    return 'Departure from $place';
  }

  @override
  String itineraryPartStop(String place) {
    return 'Stop in $place';
  }

  @override
  String itineraryPartArrival(String place) {
    return 'Arrival in $place';
  }

  @override
  String itineraryPartCheckIn(String place) {
    return 'Check-in $place';
  }

  @override
  String itineraryPartCheckOut(String place) {
    return 'Check-out $place';
  }

  @override
  String itineraryUntil(String day) {
    return 'until $day';
  }

  @override
  String get itineraryDatesFromElement => 'Day and time come from the linked element: change them in its section and they update here by themselves.';

  @override
  String get itineraryMoveUp => 'Move up';

  @override
  String get itineraryMoveDown => 'Move down';

  @override
  String get itineraryAddNew => 'New (open the section editor)';

  @override
  String get itineraryAddThis => 'Add to the itinerary';

  @override
  String get itineraryActualLink => 'Link an item';

  @override
  String get itineraryActualLinked => 'Linked item';

  @override
  String get itineraryAdded => 'Added to the itinerary.';

  @override
  String get itineraryOpen => 'Open';

  @override
  String get itineraryReorder => 'Reorder';

  @override
  String get itineraryReorderDone => 'Done';

  @override
  String get itineraryReorderHint => 'Drag the items without a time. To move an item with a time, change its time.';

  @override
  String get itineraryReorderFilters => 'Remove the filters to reorder.';

  @override
  String get itineraryShare => 'Share the day';

  @override
  String itineraryShareHeader(String date) {
    return 'Plan for $date';
  }

  @override
  String get itineraryFilterSection => 'Section';

  @override
  String get itineraryFilterPerson => 'Person';

  @override
  String get itineraryFilterStatus => 'Status';

  @override
  String get itineraryFilterDay => 'Day';

  @override
  String get itineraryAll => 'All';

  @override
  String get itineraryEmpty => 'No item with these filters.';

  @override
  String get itineraryToday => 'Today';

  @override
  String get itineraryFieldEndTime => 'End (HH:MM, optional)';

  @override
  String get itineraryEmptyState => 'You build the itinerary: add the items you want, one at a time, from the button below or from the section cards.';

  @override
  String get itineraryKindStay => 'Stay';

  @override
  String get itineraryKindTransport => 'Transport';

  @override
  String get itineraryKindReservation => 'Booking';

  @override
  String get itineraryKindRestaurant => 'Restaurant';

  @override
  String get itineraryKindSavedPlace => 'Saved place';

  @override
  String get itineraryKindBucket => 'Bucket list';

  @override
  String get itineraryKindShopping => 'Shopping';

  @override
  String get itinerarySearchHint => 'Search by name';

  @override
  String get itinerarySearchNone => 'No element found in this section.';

  @override
  String get itineraryAlreadyIn => 'Already in the itinerary';

  @override
  String get itineraryOutsideDates => 'Outside the dates';

  @override
  String get itineraryOutsideDatesHint => 'These items have a day outside the trip dates: open them and choose a day.';

  @override
  String get itineraryNoDates => 'The trip has no dates yet: set them to build the itinerary day by day.';

  @override
  String get itineraryNoDatesAction => 'Set the dates';

  @override
  String get mapOpenSection => 'Open the section';

  @override
  String get mapGoTo => 'Take me to the item';

  @override
  String get mapFilterInItinerary => 'In the itinerary';

  @override
  String get mapFilterInItineraryDim => 'Dim those already added';

  @override
  String get mapLegend => 'Legend';

  @override
  String get mapLegendHint => 'The kind comes from the section, the category and the name of the place.';

  @override
  String get mapLegendRoutes => 'Dashed line and numbers: order of the day, not a route';

  @override
  String get mapLegendRoutesHint => 'It joins the stops of each day in the itinerary order. For the real way, open the route on Google Maps.';

  @override
  String get mapKindStay => 'Stay';

  @override
  String get mapKindFlight => 'Flight';

  @override
  String get mapKindTrain => 'Train';

  @override
  String get mapKindBus => 'Bus';

  @override
  String get mapKindFerry => 'Ferry';

  @override
  String get mapKindCar => 'Car and transfer';

  @override
  String get mapKindTransport => 'Other transport';

  @override
  String get mapKindTicket => 'Ticket or entry';

  @override
  String get mapKindTour => 'Tour or excursion';

  @override
  String get mapKindRestaurant => 'Restaurant and food';

  @override
  String get mapKindTemple => 'Temple, shrine or church';

  @override
  String get mapKindMuseum => 'Museum or gallery';

  @override
  String get mapKindPark => 'Park, garden and nature';

  @override
  String get mapKindSight => 'Sight';

  @override
  String get mapKindShopping => 'Shopping';

  @override
  String get mapKindNightlife => 'Nightlife';

  @override
  String get mapKindCity => 'City or area';

  @override
  String get mapKindExperience => 'Experience or event';

  @override
  String get mapKindPlace => 'Place';

  @override
  String get mapKindFree => 'Free item';

  @override
  String get mapOpenMaps => 'Open in Maps';

  @override
  String mapPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String get mapNorth => 'North up';

  @override
  String mapWithoutPosition(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count without a position',
      one: '1 without a position',
    );
    return '$_temp0';
  }

  @override
  String get mapMissingTitle => 'Without a position';

  @override
  String get mapMissingHint => 'These items are not on the map because they have no place. Tap to open the section and add one.';

  @override
  String get mapError => 'Map not available now.';

  @override
  String get mapNearMe => 'Near me';

  @override
  String get mapNearYou => 'Near you';

  @override
  String get mapNearFromBucket => 'From the bucket list';

  @override
  String mapNearWalk(int minutes) {
    return '$minutes min on foot';
  }

  @override
  String get mapNearGo => 'Go';

  @override
  String get mapSubtitle => 'The whole trip on one map';

  @override
  String get mapSearchHint => 'Search a place of the trip';

  @override
  String get mapDirections => 'Directions';

  @override
  String get mapNearNoPosition => 'Position not available: check the browser permission.';

  @override
  String get mapNearEmpty => 'No place with a position in the trip.';

  @override
  String get mapRetry => 'Try again';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsSupportSubtitle => 'Report a problem, suggest an idea, contacts';

  @override
  String get supportTitle => 'Support';

  @override
  String get supportReportProblem => 'Report a problem';

  @override
  String get supportReportProblemSubtitle => 'Write what does not work';

  @override
  String get supportSuggestIdea => 'Suggest an idea';

  @override
  String get supportSuggestIdeaSubtitle => 'What you would like in the app';

  @override
  String get supportCompliance => 'Compliance and rules';

  @override
  String get supportComplianceSubtitle => 'The rules we follow and how';

  @override
  String get supportContacts => 'Contacts';

  @override
  String get supportContactsSubtitle => 'Write us an email at the support address';

  @override
  String get supportEmailBugSubject => 'Amaterasu Trip: problem report';

  @override
  String get supportEmailIdeaSubject => 'Amaterasu Trip: an idea';

  @override
  String supportEmailBugBody(String version, String build, String language) {
    return 'Describe the problem here: what you were doing, what you expected and what happened.\n\n\n---\nVersion $version (build $build) · language $language';
  }

  @override
  String supportEmailIdeaBody(String version, String build, String language) {
    return 'Write your idea here: what you would like to do and in which section.\n\n\n---\nVersion $version (build $build) · language $language';
  }

  @override
  String get supportNoTracking => 'No automatic error log and no usage statistics: only what you write reaches us.';

  @override
  String get faqGroup1 => 'Getting started';

  @override
  String get faqQ1 => 'How do I create a trip?';

  @override
  String get faqA1 => 'Go to Trips and tap \"New trip\". Choose name, dates and destination: you can add the rest whenever you like.';

  @override
  String get faqQ2 => 'What are Before, During and After?';

  @override
  String get faqA2 => 'They are the phases of the trip, set by its dates. The trip Home changes: before it helps you get ready, during it shows the day, after it gathers your memories.';

  @override
  String get faqQ3 => 'How do I sign in?';

  @override
  String get faqA3 => 'With your email and a password, or with your Google account.';

  @override
  String get faqQ4 => 'Can I change the language?';

  @override
  String get faqA4 => 'Yes, in Settings > Language: Italian or English.';

  @override
  String get faqGroup2 => 'Trip and group';

  @override
  String get faqQ5 => 'How do I invite the group?';

  @override
  String get faqA5 => 'Open the trip settings, then Travellers and \"Invite traveller\". Share the private link with whoever you want. You can revoke it or create a new one.';

  @override
  String get faqQ6 => 'Who can edit the trip?';

  @override
  String get faqA6 => 'Every traveller can add and edit the contents. Only the organizer can delete the trip.';

  @override
  String get faqQ7 => 'How do I leave a trip?';

  @override
  String get faqA7 => 'In Travellers tap your name and then \"Leave trip\". The organizer cannot leave: they can delete the trip.';

  @override
  String get faqQ8 => 'Does the app give directions?';

  @override
  String get faqA8 => 'No. Tapping \"Directions\" or \"Open in Maps\" opens Google Maps with the route.';

  @override
  String get faqGroup3 => 'Expenses';

  @override
  String get faqQ9 => 'What is the difference between group and personal expenses?';

  @override
  String get faqA9 => 'Group expenses are split among the travellers and everyone sees them. Personal ones are visible only to you.';

  @override
  String get faqQ10 => 'How do I settle up?';

  @override
  String get faqA10 => 'In Expenses tap \"Balances\": you see who owes whom. When someone has paid you, even outside the app, tap \"Mark as paid\".';

  @override
  String get faqQ11 => 'Can I use different currencies?';

  @override
  String get faqA11 => 'Yes. Each expense stays in its own currency. Converted amounts are only a guide and do not change the expense.';

  @override
  String get faqQ12 => 'Who sees my personal expenses?';

  @override
  String get faqA12 => 'Only you. The others see neither the amount nor the title.';

  @override
  String get faqQ20 => 'Why is a change pending?';

  @override
  String get faqA20 => 'When someone changes a group expense, the people involved can reject the change. If nobody rejects it within 3 days, the change can be applied. The organizer can decide sooner: \"Apply now\" or \"Reject\".';

  @override
  String get faqGroup4 => 'Account and privacy';

  @override
  String get faqQ13 => 'Where is my data?';

  @override
  String get faqA13 => 'On protected Google Firebase servers. We only save what you write.';

  @override
  String get faqQ14 => 'How do I download my data?';

  @override
  String get faqA14 => 'In Settings > Privacy > Data export: you get a single file with your profile and your trips\' data.';

  @override
  String get faqQ15 => 'How do I delete my account?';

  @override
  String get faqA15 => 'In Settings > Account > Delete account. First delete the trips you organize; you leave the others automatically.';

  @override
  String get faqQ16 => 'Do you collect statistics about me?';

  @override
  String get faqA16 => 'No. The app uses no usage statistics and no profiling cookies.';

  @override
  String get faqGroup5 => 'Problems';

  @override
  String get faqQ17 => 'What works without a connection?';

  @override
  String get faqA17 => 'The Google map and the place photos need a connection. For the rest, try again as soon as you are back online.';

  @override
  String get faqA17Offline => 'The trips you opened stay on the device and can be viewed offline, as long as the page stays open. The Google map and the place photos need a connection. You can see and remove the saved trips in Settings > Data and offline.';

  @override
  String get faqQ18 => 'How do I report a problem?';

  @override
  String get faqA18 => 'In Support tap \"Report a problem\": your email app opens with the version already filled in.';

  @override
  String get faqQ19 => 'How do I suggest an idea?';

  @override
  String get faqA19 => 'In Support tap \"Suggest an idea\": your email app opens.';

  @override
  String get supportFaqSearch => 'Search the questions';

  @override
  String get supportFaqNone => 'No question found.';

  @override
  String get supportFaqTitle => 'Frequently asked questions';

  @override
  String get supportWriteUs => 'Write to us';

  @override
  String get supportComplianceApplies => 'Applies to us';

  @override
  String get supportComplianceYes => 'Yes';

  @override
  String get supportComplianceNo => 'No';

  @override
  String get supportCompliancePartial => 'Partly';

  @override
  String supportComplianceDisclaimer(String date) {
    return 'Principles we apply, not a certification nor legal advice. Last check: $date. Points «to be verified» have not been confirmed.';
  }

  @override
  String get complianceTitle => 'Rules we comply with';

  @override
  String get complianceDetails => 'Details and sources';

  @override
  String get complianceNotNeeded => 'Not needed';

  @override
  String get complianceInPart => 'Partly';

  @override
  String get complianceGdpr => 'GDPR';

  @override
  String get complianceGdprWhy => 'Data in the European Union, only what you write.';

  @override
  String get complianceRights => 'Your rights';

  @override
  String get complianceRightsWhy => 'See, correct, export to a file and delete your data from the app.';

  @override
  String get complianceCookies => 'Cookies (ePrivacy)';

  @override
  String get complianceCookiesWhy => 'No profiling cookies; the reCAPTCHA ones are still to be checked.';

  @override
  String get complianceAccessibility => 'Accessibility (EAA)';

  @override
  String get complianceAccessibilityWhy => 'Bigger text, bold, a dyslexia-friendly font and fewer animations; a full check is still to do.';

  @override
  String get compliancePayments => 'Payments (PSD2)';

  @override
  String get compliancePaymentsWhy => 'The app does not move money: it only records expenses.';

  @override
  String get complianceMinors => 'Minors (Italian Privacy Code)';

  @override
  String get complianceMinorsWhy => 'The app does not ask for age: to check whether a minimum age is needed.';

  @override
  String get complianceTerms => 'Policy and terms';

  @override
  String get complianceTermsWhy => 'The privacy policy is online; the terms of use are still to be written.';

  @override
  String get complianceFirebase => 'Firebase and Google Cloud';

  @override
  String get complianceFirebaseWhy => 'Security rules proven by tests, servers in Europe.';

  @override
  String get complianceMaps => 'Google Maps';

  @override
  String get complianceMapsWhy => 'Photos are never saved; phone and website saved in your fields: to check.';

  @override
  String get complianceDrive => 'Google Drive';

  @override
  String get complianceDriveWhy => 'Only the files the app creates; Google\'s review is still to do before launch.';

  @override
  String get complianceOpenData => 'Open data';

  @override
  String get complianceOpenDataWhy => 'Weather, Country info and rates with source and licence shown.';

  @override
  String get complianceCfr => '21 CFR Part 11';

  @override
  String get complianceCfrWhy => 'Only the inspiration for the Audit Trail, not a rule for us.';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceSubtitle => 'Text, units, dates and currencies';

  @override
  String get appearanceTextSize => 'Text size';

  @override
  String get appearanceUnits => 'Units';

  @override
  String get appearanceUnitsKm => 'Kilometres';

  @override
  String get appearanceUnitsMi => 'Miles';

  @override
  String get appearanceDateFormat => 'Date format';

  @override
  String get appearanceDateLocale => 'Like the language';

  @override
  String get appearanceTimeFormat => 'Time format';

  @override
  String get appearanceTime24 => '24 hours';

  @override
  String get appearanceTime12 => '12 hours (AM/PM)';

  @override
  String get appearanceCurrencies => 'Currencies';

  @override
  String get appearanceIntro => 'Choose how the app shows texts, units, dates, times and amounts. The choices apply on this device and in your profile; saved amounts do not change.';

  @override
  String get appearanceDateTime => 'Date and time';

  @override
  String appearanceCurrenciesSummary(String entry, String shown) {
    return 'New items: $entry · Display: $shown';
  }

  @override
  String get appearanceDefaultCurrency => 'Currency for new entries';

  @override
  String get appearanceDisplayCurrency => 'Display currency';

  @override
  String get appearanceCurrencyTrip => 'the trip\'s';

  @override
  String get appearanceDisplayOriginal => 'the original one';

  @override
  String appearanceDisplayFollows(String currency) {
    return 'like new entries ($currency)';
  }

  @override
  String get appearanceCurrencyAuto => 'Back to the automatic value';

  @override
  String get settingsSupportV2 => 'Support';

  @override
  String get settingsSupportSubV2 => 'Questions and reports';

  @override
  String get settingsAppearanceSubV2 => 'Theme, dates and currencies';

  @override
  String get settingsDataOfflineSubV2 => 'Trips available offline';

  @override
  String get appearanceTheme => 'Theme';

  @override
  String get appearanceThemeDark => 'Dark';

  @override
  String get appearanceThemeSoon => 'The light theme and \"Same as system\" will come later: for now Amaterasu Trip is dark only.';

  @override
  String appearanceCurrenciesSummaryV2(Object entry, Object shown) {
    return 'New expenses in $entry, amounts shown in $shown';
  }

  @override
  String get appearanceCurrencyTripShort => 'the trip currency';

  @override
  String get appearanceDisplayOriginalShort => 'their original currency';

  @override
  String get dataPageIntro => 'Downloaded trips open even without a connection. Google maps and photos need to be online.';

  @override
  String get dataGroupOffline => 'Offline';

  @override
  String get appearanceOriginalsUnchanged => 'Original amounts stay unchanged: the display currency only changes how you see them.';

  @override
  String get appearanceSaveFailed => 'Choice saved on this device, but not in the profile. Try again later.';

  @override
  String get appearancePreview => 'Preview';

  @override
  String appearancePreviewLine(String date, String time, String distance) {
    return '$date · $time · $distance on foot';
  }

  @override
  String get appearanceCancel => 'Cancel';

  @override
  String get appearanceConfirm => 'Confirm';

  @override
  String get appearancePending => 'Choices apply after Confirm.';

  @override
  String get sectionsCategories => 'Custom categories';

  @override
  String get sectionsCategoryNew => 'New category';

  @override
  String get sectionsCategoryAdd => 'Add the category';

  @override
  String get sectionsCategoriesFull => 'At most 5 categories';

  @override
  String get sectionsCategoriesUsed => 'Already used in the trip';

  @override
  String get sectionsFilterCustomCategory => 'Custom category';

  @override
  String get zoneLabel => 'Time zone';

  @override
  String get zoneNone => 'choose the city';

  @override
  String get zoneRemove => 'Remove the time zone';

  @override
  String get zoneSheetTitle => 'Time zone of the city';

  @override
  String get zoneSearchHint => 'Write a city, e.g. venice';

  @override
  String get zoneSearch => 'Search';

  @override
  String get zoneNoResults => 'No city found.';

  @override
  String get zoneSearchError => 'Search not available now. Try again later.';

  @override
  String zoneLocalTime(String place, String time) {
    return '$place, local time $time';
  }

  @override
  String whatsNewTitle(String version) {
    return 'What\'s new in version $version';
  }

  @override
  String get whatsNewOk => 'Got it';

  @override
  String get versionsTitle => 'All versions';

  @override
  String get versionsOpen => 'Tap to see all versions';

  @override
  String get commonLinksInvalid => 'Useful links: write addresses starting with http:// or https:// (at most 10).';

  @override
  String get commonLinkCopy => 'Copy link';

  @override
  String get commonLinkOpen => 'Open link';

  @override
  String get commonMapsOpenFailed => 'Could not open Google Maps.';

  @override
  String get staysEmptyBody => 'Add hotels, apartments and other places to stay: dates, booking and links in one place.';

  @override
  String get staysAdd => 'Add accommodation';

  @override
  String get staysLoadError => 'Unable to load the accommodation.';

  @override
  String get staysStatusBooked => 'Booked';

  @override
  String get staysStatusToConfirm => 'To be confirmed';

  @override
  String get staysStatusCancelled => 'Cancelled';

  @override
  String get staysCheckIn => 'Check-in';

  @override
  String get staysCheckOut => 'Check-out';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
      zero: 'Same day',
    );
    return '$_temp0';
  }

  @override
  String staysBookedVia(String platform) {
    return 'Booked on $platform';
  }

  @override
  String get staysPlatformBooking => 'Booking.com';

  @override
  String get staysPlatformAirbnb => 'Airbnb';

  @override
  String get staysPlatformPropertySite => 'Property website';

  @override
  String get staysPlatformAgency => 'Agency';

  @override
  String get staysPlatformOther => 'Other';

  @override
  String staysConfirmationCode(String code) {
    return 'Code: $code';
  }

  @override
  String get staysLinkBooking => 'Booking';

  @override
  String get staysLinkProperty => 'Property website';

  @override
  String get staysOpenMap => 'Map';

  @override
  String staysGuests(String names) {
    return 'Guests: $names';
  }

  @override
  String get staysFormerGuest => 'Former traveler';

  @override
  String staysOverlapWarning(String first, String second) {
    return '$first and $second overlap in their dates.';
  }

  @override
  String get staysEdit => 'Edit';

  @override
  String get staysDelete => 'Delete';

  @override
  String get staysDeleteTitle => 'Delete this accommodation?';

  @override
  String staysDeleteBody(String name) {
    return '$name will be deleted for all travelers. If the booking was only cancelled, set the status to \"Cancelled\" instead.';
  }

  @override
  String get staysDeleted => 'Accommodation deleted.';

  @override
  String get staysDeleteError => 'Unable to delete the accommodation.';

  @override
  String get staysCancel => 'Cancel';

  @override
  String get staysEditorNewTitle => 'New accommodation';

  @override
  String get staysEditorEditTitle => 'Edit accommodation';

  @override
  String get staysSectionPlace => 'Place';

  @override
  String get staysSectionDates => 'Dates and times';

  @override
  String get staysSectionStatus => 'Status';

  @override
  String get staysSectionType => 'Type of stay';

  @override
  String get staysTypeHotel => 'Hotel';

  @override
  String get staysTypeBnb => 'B&B';

  @override
  String get staysTypeApartment => 'Apartment';

  @override
  String get staysTypeHostel => 'Hostel';

  @override
  String get staysTypeCamping => 'Campsite';

  @override
  String get staysTypeOther => 'Other';

  @override
  String get staysSectionContacts => 'Contacts';

  @override
  String get staysPhone => 'Phone (optional)';

  @override
  String get staysEmail => 'Email (optional)';

  @override
  String get staysErrPhone => 'The phone can contain only digits, spaces and + ( ) . / - (4 to 40 characters).';

  @override
  String get staysErrEmail => 'Enter a valid email, for example name@example.com.';

  @override
  String get staysContact => 'Contact';

  @override
  String staysContactTitle(String name) {
    return 'Contact $name';
  }

  @override
  String get placesContactPhone => 'Phone';

  @override
  String get placesContactEmail => 'Email';

  @override
  String get placesContactWebsite => 'Website';

  @override
  String get placesContactCall => 'Call';

  @override
  String get placesContactWrite => 'Write';

  @override
  String get placesContactOpen => 'Open';

  @override
  String get placesContactCopy => 'Copy';

  @override
  String get placesContactCopied => 'Copied to the clipboard.';

  @override
  String get placesContactOpenFailed => 'Unable to open the app. You can copy the details.';

  @override
  String get placesContactClose => 'Close';

  @override
  String get placesPhotoPrevious => 'Previous photo';

  @override
  String get placesPhotoNext => 'Next photo';

  @override
  String get staysFilters => 'Filters';

  @override
  String staysFiltersActive(int count) {
    return 'Filters ($count)';
  }

  @override
  String staysFiltersShown(int shown, int total) {
    return '$shown of $total';
  }

  @override
  String get staysFiltersClear => 'Clear filters';

  @override
  String get staysFiltersDone => 'Done';

  @override
  String get staysFilterWhen => 'When';

  @override
  String get staysFilterAll => 'All';

  @override
  String get staysFilterUpcoming => 'Upcoming';

  @override
  String get staysFilterPast => 'Past';

  @override
  String get staysSortTitle => 'Order';

  @override
  String get staysSortAsc => 'Check-in: earliest first';

  @override
  String get staysSortDesc => 'Check-in: latest first';

  @override
  String get staysNoMatchBody => 'Try changing or clearing the filters to see the other stays.';

  @override
  String get staysViewCards => 'Cards';

  @override
  String get staysViewList => 'List';

  @override
  String get staysViewDetails => 'Details';

  @override
  String get staysExpense => 'Expense';

  @override
  String get staysSectionBooking => 'Booking';

  @override
  String get staysSectionGuests => 'Guests';

  @override
  String get staysSectionNotes => 'Notes';

  @override
  String get staysName => 'Accommodation name';

  @override
  String get placesSearchHint => 'Search on Google: name or address';

  @override
  String get placesSearchButton => 'Search';

  @override
  String get placesSearchError => 'Search unavailable. Please retry.';

  @override
  String get placesLoadError => 'Unable to load this place.';

  @override
  String get placesNoResults => 'No results.';

  @override
  String get placesLinked => 'Place linked to Google Maps';

  @override
  String get placesUnlink => 'Unlink';

  @override
  String get staysAddress => 'Address (optional)';

  @override
  String get staysCity => 'City (optional)';

  @override
  String get staysCountry => 'Country (optional)';

  @override
  String get staysCheckInDay => 'Check-in day';

  @override
  String get staysCheckOutDay => 'Check-out day';

  @override
  String get staysCheckInTime => 'Check-in time';

  @override
  String get staysCheckOutTime => 'Check-out time';

  @override
  String get staysTimeNone => 'No time set';

  @override
  String get staysTimeClear => 'Remove time';

  @override
  String get staysBookedViaLabel => 'Booked on (optional)';

  @override
  String get staysBookedViaNone => 'Not specified';

  @override
  String get staysBookedViaOther => 'Which platform?';

  @override
  String get staysBookingUrl => 'Booking link (optional)';

  @override
  String get staysInfoBooking => 'Booking';

  @override
  String get staysPropertyUrl => 'Property website link (optional)';

  @override
  String get staysCode => 'Confirmation code (optional)';

  @override
  String get staysGuestsHint => 'Who sleeps here (optional)';

  @override
  String get staysNotes => 'Notes (optional)';

  @override
  String get staysSave => 'Save';

  @override
  String get staysSaved => 'Accommodation saved.';

  @override
  String get staysSaveError => 'Unable to save the accommodation. Check your connection and try again.';

  @override
  String get staysErrName => 'Enter the accommodation name.';

  @override
  String staysErrTooLong(int max) {
    return 'Text too long (maximum $max characters).';
  }

  @override
  String get staysErrDates => 'Check-out cannot be before check-in.';

  @override
  String get staysErrTime => 'Invalid time.';

  @override
  String get staysErrCoordinates => 'Invalid place coordinates.';

  @override
  String get staysErrOther => 'Enter where it was booked.';

  @override
  String get staysErrLink => 'The link must start with http:// or https:// and contain no spaces.';

  @override
  String get staysErrGuests => 'At most 50 guests.';

  @override
  String get staysErrExpense => 'Invalid linked expense.';

  @override
  String get staysErrCost => 'Invalid expected cost: enter an amount above zero in the currency format.';

  @override
  String get staysErrExtras => 'Arrival, access or tax: check the data (time, amount, people from 1 to 50).';

  @override
  String get staysSectionArrival => 'Arrival, access and tax';

  @override
  String get staysLateArrival => 'Late arrival (time)';

  @override
  String get staysReception => 'Reception contact';

  @override
  String get staysDoorCode => 'Door code';

  @override
  String get staysWifiName => 'Wi-Fi name';

  @override
  String get staysWifiPassword => 'Wi-Fi password';

  @override
  String get staysAccessNotes => 'Access instructions';

  @override
  String get staysCityTax => 'City tax per person per night';

  @override
  String get staysCityTaxPersons => 'People paying the tax';

  @override
  String get staysCityTaxPersonsHint => 'When empty, the guests of the stay are used.';

  @override
  String staysLateArrivalValue(String time) {
    return 'Arrival at $time';
  }

  @override
  String staysReceptionValue(String contact) {
    return 'Reception: $contact';
  }

  @override
  String staysDoorCodeValue(String code) {
    return 'Door code: $code';
  }

  @override
  String staysWifiValue(String value) {
    return 'Wi-Fi: $value';
  }

  @override
  String staysCityTaxEach(String amount) {
    return 'City tax: $amount per person per night';
  }

  @override
  String staysCityTaxValue(String total, String amount, int nights, int persons) {
    return 'City tax: $total ($amount × $nights nights × $persons people)';
  }

  @override
  String get staysSectionCost => 'Cost and cancellation';

  @override
  String get staysCost => 'Expected cost';

  @override
  String get staysCostCurrency => 'Currency';

  @override
  String get staysCostHint => 'Optional: it will be the starting amount of “Create expense”.';

  @override
  String get staysFreeCancellation => 'Free cancellation until';

  @override
  String get staysFreeCancellationNone => 'no date';

  @override
  String get staysFreeCancellationClear => 'Remove the date';

  @override
  String get staysSectionServices => 'Services and directions';

  @override
  String get staysAmenityBreakfast => 'Breakfast';

  @override
  String get staysAmenityParking => 'Parking';

  @override
  String get staysAmenityWifi => 'Wi-Fi';

  @override
  String get staysAmenityKitchen => 'Kitchen';

  @override
  String get staysDirections => 'How to get there';

  @override
  String staysCancellationUntil(String date) {
    return 'Free cancellation until $date';
  }

  @override
  String staysCancellationSoon(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Free cancellation: $count days left ($date)',
      one: 'Free cancellation: 1 day left ($date)',
      zero: 'Free cancellation: last day today',
    );
    return '$_temp0';
  }

  @override
  String staysCancellationExpired(String date) {
    return 'Free cancellation ended on $date';
  }

  @override
  String staysCostEstimated(String amount) {
    return 'Expected cost: $amount';
  }

  @override
  String staysAmenities(String list) {
    return 'Included: $list';
  }

  @override
  String staysGapsWarning(int count, String nights) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights of the trip without a stay: $nights.',
      one: '1 night of the trip without a stay: $nights.',
    );
    return '$_temp0';
  }

  @override
  String get staysGapsHint => 'Just a reminder: if it is on purpose, you can ignore it.';

  @override
  String get sectionsViewCards => 'Cards';

  @override
  String get sectionsViewList => 'List';

  @override
  String get sectionsViewDetails => 'Details';

  @override
  String get sectionsEdit => 'Edit';

  @override
  String get sectionsDelete => 'Delete';

  @override
  String get sectionsMore => 'More actions';

  @override
  String get sectionsCancel => 'Cancel';

  @override
  String get sectionsSave => 'Save';

  @override
  String get sectionsSaved => 'Saved.';

  @override
  String get sectionsSaveError => 'Could not save. Check the connection and try again.';

  @override
  String get sectionsLoadError => 'Could not load the data. Try again later.';

  @override
  String get sectionsDeleteTitle => 'Delete for everyone?';

  @override
  String sectionsDeleteBody(String name) {
    return '“$name” will be deleted for every traveler. This cannot be undone.';
  }

  @override
  String get sectionsDeleted => 'Deleted.';

  @override
  String get sectionsDeleteError => 'Could not delete: only its creator or the trip owner can delete it.';

  @override
  String get sectionsOpenMap => 'Open in Google Maps';

  @override
  String get sectionsOpen => 'Open';

  @override
  String get sectionsOpenMapShort => 'Open in Maps';

  @override
  String get sectionsInfo => 'Info';

  @override
  String get sectionsAddDetails => 'Add details';

  @override
  String get sectionsStepBack => 'Back';

  @override
  String get sectionsStepNext => 'Next';

  @override
  String sectionsStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get sectionsAddChoiceTitle => 'How do you want to add it?';

  @override
  String get sectionsAddSearchMaps => 'Search Google Maps';

  @override
  String get sectionsAddSearchMapsHint => 'Find the place and the address and position fill in by themselves';

  @override
  String get sectionsAddManual => 'Enter manually';

  @override
  String get sectionsAddManualHint => 'Write the name, address and details yourself';

  @override
  String get sectionsAddChoiceHint => 'Choose how to start: you can change everything later.';

  @override
  String get sectionsAddPasteLink => 'Paste a link';

  @override
  String get sectionsAddPasteLinkHint => 'From Google Maps or the place\'s website';

  @override
  String get sectionsAddPasteLinkField => 'Link';

  @override
  String get sectionsAddPasteLinkGo => 'Continue';

  @override
  String get sectionsAddPasteLinkUnknown => 'I can\'t find the name in the link: type it in the search.';

  @override
  String sectionsSummaryRestaurants(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restaurants',
      one: '1 restaurant',
    );
    return '$_temp0 · $other booked';
  }

  @override
  String sectionsSummaryTransport(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count legs',
      one: '1 leg',
    );
    return '$_temp0 · $other booked';
  }

  @override
  String sectionsSummaryBookings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings',
      one: '1 booking',
    );
    return '$_temp0';
  }

  @override
  String sectionsSummaryExpiring(int count) {
    return '$count due soon';
  }

  @override
  String sectionsSummaryPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved places',
      one: '1 saved place',
    );
    return '$_temp0';
  }

  @override
  String sectionsSummaryChecklists(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lists',
      one: '1 list',
    );
    return '$_temp0 · before and after the trip';
  }

  @override
  String sectionsSummaryNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count group notes',
      one: '1 group note',
    );
    return '$_temp0';
  }

  @override
  String sectionsSummaryMemories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days written',
      one: '1 day written',
    );
    return 'Group diary · $_temp0';
  }

  @override
  String sectionsSummaryShopping(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things',
      one: '1 thing',
    );
    return '$_temp0 · $other bought';
  }

  @override
  String sectionsSummaryStays(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stays',
      one: '1 stay',
    );
    String _temp1 = intl.Intl.pluralLogic(
      other,
      locale: localeName,
      other: '$other nights covered',
      one: '1 night covered',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String sectionsStaysAllCovered(int count) {
    return 'All $count nights have a place to stay';
  }

  @override
  String placesAllIntro(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count places of the trip, from every section',
      one: 'The only place of the trip, from every section',
    );
    return '$_temp0';
  }

  @override
  String get placesAll => 'All';

  @override
  String get placesOther => 'Other places';

  @override
  String get placesNoZone => 'No area';

  @override
  String get placesOnce => 'Each place appears once, even if it is in more sections. Tap it to open it where it is saved.';

  @override
  String get placesViewList => 'List';

  @override
  String get placesViewMap => 'Map';

  @override
  String sectionsSummaryBucket(int count, int members, int toVote) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ideas',
      one: '1 idea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members travellers',
      one: '1 traveller',
    );
    return '$_temp0 · $_temp1 · $toVote to vote';
  }

  @override
  String get stripPrevious => 'Back';

  @override
  String get stripNext => 'Forward';

  @override
  String homeGreeting(String name) {
    return 'Hi, $name';
  }

  @override
  String get homeGreetingNoName => 'Hi!';

  @override
  String get homeSubtitle => 'Pick up your trips from here.';

  @override
  String get homeNowTrip => 'On the road now';

  @override
  String get homeNextTrip => 'Your next trip';

  @override
  String homeCountdown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Starts in $count days',
      one: 'Starts tomorrow',
      zero: 'Starts today',
    );
    return '$_temp0';
  }

  @override
  String get homeOtherTrips => 'Other trips';

  @override
  String get homeNoTrips => 'You have no trips planned yet: create one to start.';

  @override
  String get homeAllTrips => 'All my trips';

  @override
  String get homeGoodMorning => 'Good morning';

  @override
  String get homeGoodAfternoon => 'Good afternoon';

  @override
  String get homeGoodEvening => 'Good evening';

  @override
  String get homeNextTripTitle => 'Next trip';

  @override
  String get homeBeforeDeparture => 'Before departure';

  @override
  String homeDaysToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days to departure',
      one: 'day to departure',
    );
    return '$_temp0';
  }

  @override
  String get homeOtherTripsTitle => 'Other trips';

  @override
  String get homeOtherTripsNone => 'No other trips for now. New and finished trips will appear here.';

  @override
  String get homeMissingTitle => 'What is missing';

  @override
  String get homeOtherTripsHikari => 'For now there is only this trip. When you create another one, you will find it here.';

  @override
  String get homeTripsError => 'Could not load the trips. Try again later.';

  @override
  String get tripHomeBefore => 'Before the trip';

  @override
  String get tripHomeDuring => 'During the trip';

  @override
  String get tripHomeAfter => 'After the trip';

  @override
  String get tripHomeCountdownTitle => 'Countdown';

  @override
  String tripHomeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days to go',
      one: '1 day to go',
      zero: 'We leave today',
    );
    return '$_temp0';
  }

  @override
  String get tripHomeDuringTitle => 'Today';

  @override
  String get tripHomeAfterTitle => 'Trip over';

  @override
  String tripHomeEnded(String day) {
    return 'Ended on $day';
  }

  @override
  String get tripHomeReadyTitle => 'Are you ready?';

  @override
  String get tripCloseTitle => 'Close the trip';

  @override
  String tripCloseBackSince(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'back for $days days',
      one: 'back for 1 day',
      zero: 'back today',
    );
    return '$_temp0';
  }

  @override
  String get tripCloseHikari => 'Welcome back! Four things and the trip is archived properly.';

  @override
  String get tripCloseAccounts => 'Accounts settled';

  @override
  String get tripCloseAccountsHint => 'Check that nobody owes anything';

  @override
  String get tripCloseRate => 'Rate the places';

  @override
  String get tripCloseRateHint => 'Restaurants tried and places visited';

  @override
  String get tripCloseFolder => 'Memories folder';

  @override
  String get tripCloseFolderHint => 'Add the link to the shared photos';

  @override
  String get tripCloseReport => 'Export the report';

  @override
  String get tripCloseReportHint => 'PDF of the whole trip, to keep';

  @override
  String get tripCloseFooter => 'When you are done the trip moves to \"Archive\" (always available).';

  @override
  String get tripCloseArchive => 'Archive the trip';

  @override
  String get tripCloseOpenHint => 'Four steps to archive it';

  @override
  String get tripHomeDirections => 'Directions';

  @override
  String tripHomeAtHome(String time) {
    return 'At home $time';
  }

  @override
  String get tripHomeConvert => 'Convert';

  @override
  String get tripHomeEmergencies => 'Emergencies';

  @override
  String get tripHomeReadiness => 'Readiness';

  @override
  String tripHomeReadyOf(int done, int total) {
    return '$done of $total';
  }

  @override
  String get tripHomePreparing => 'Getting ready';

  @override
  String get tripHomePhaseByDates => 'the phase changes by itself with the dates';

  @override
  String tripHomeDaysLeftLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days left',
      one: 'day left',
    );
    return '$_temp0';
  }

  @override
  String get tripHomeBucketIdeas => 'bucket ideas';

  @override
  String get tripHomeReadyPercent => 'readiness';

  @override
  String get tripHomeReadyStays => 'A stay for every night';

  @override
  String tripHomeReadyStaysMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights without a stay',
      one: '1 night without a stay',
    );
    return '$_temp0';
  }

  @override
  String get tripHomeReadyOutbound => 'Outbound transport';

  @override
  String get tripHomeReadyReturn => 'Return transport';

  @override
  String get tripHomeReadyPacking => 'Packing done';

  @override
  String get tripHomeReadyBudget => 'Personal budget set';

  @override
  String get tripHomeDeadlinesTitle => 'Next deadlines';

  @override
  String tripHomeBookBy(String day, String name) {
    return '$day · book by: $name';
  }

  @override
  String tripHomeFreeCancel(String day, String name) {
    return '$day · free cancellation: $name';
  }

  @override
  String tripHomeCheckIn(String day, String name) {
    return '$day · online check-in opens: $name';
  }

  @override
  String get tripHomePackingTitle => 'Packing';

  @override
  String get tripHomeTodayTitle => 'Today';

  @override
  String get tripHomeTodayEmpty => 'Nothing planned for today.';

  @override
  String tripHomeTodayCheckIn(String name) {
    return 'Check-in: $name';
  }

  @override
  String tripHomeTodayCheckOut(String name) {
    return 'Check-out: $name';
  }

  @override
  String tripHomeNext(String time, String name) {
    return 'Next at $time: $name';
  }

  @override
  String get tripHomePlaceTitle => 'On site';

  @override
  String tripHomeLocalTime(String time, String zone) {
    return 'Local time $time ($zone)';
  }

  @override
  String get tripHomeQuickTitle => 'Quick actions';

  @override
  String get tripHomeAddExpense => 'Add expense';

  @override
  String get tripHomeAddNote => 'Add note';

  @override
  String get tripHomeWeatherToday => 'Today\'s weather';

  @override
  String tripHomeWeatherStart(String day) {
    return 'Weather on departure ($day)';
  }

  @override
  String get tripHomeSpentTitle => 'Expenses';

  @override
  String tripHomeSpentSoFar(String amount) {
    return 'So far: $amount';
  }

  @override
  String tripHomeSpentToday(String amount) {
    return 'Today: $amount';
  }

  @override
  String get tripHomeDebtsTitle => 'Open debts';

  @override
  String get tripHomeDebtsAfter => 'Bills to settle';

  @override
  String get tripHomeDebtsNone => 'Nothing left to settle.';

  @override
  String tripHomeYouOwe(String name) {
    return 'You owe $name';
  }

  @override
  String tripHomeOwesYou(String name) {
    return '$name owes you';
  }

  @override
  String get bucketLinkOpenFailed => 'Could not open the link. You can copy it and open it in your browser.';

  @override
  String get bucketDeleteRequestBody => 'You are about to request deletion of this idea. It will not be deleted immediately: the Organiser must review the request.';

  @override
  String get bucketFindPlaceHint => 'Find a place on Google Maps or enter details manually.';

  @override
  String get bucketCheckFields => 'Check required fields, duration and links (up to 20 valid URLs).';

  @override
  String get bucketNoDuplicateCreated => 'No second idea was created. You can change the name or select another place.';

  @override
  String bucketProposedDeletions(int count) {
    return 'Ideas proposed for deletion: $count';
  }

  @override
  String bucketDeleteForever(String name) {
    return 'The idea \"$name\" and its votes will be permanently deleted.';
  }

  @override
  String bucketTotalLoaded(int total, int loaded) {
    return '$loaded of $total ideas shown';
  }

  @override
  String get bucketLoadFailed => 'Load failed. Please retry.';

  @override
  String get bucketCouldNotOpenGoogle => 'Could not open Google Maps.';

  @override
  String get bucketEditActivity => 'Edit idea';

  @override
  String get bucketGroup => 'Group';

  @override
  String get bucketVotes => 'votes';

  @override
  String bucketVotedOf(int count, int total) {
    return '$count of $total voted';
  }

  @override
  String get bucketAllVoted => 'Everyone voted';

  @override
  String bucketMissingVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes missing',
      one: '1 vote missing',
    );
    return '$_temp0';
  }

  @override
  String get bucketOpenLink => 'Open link';

  @override
  String get bucketTheLinkIsInvalid => 'The link is invalid.';

  @override
  String get bucketCopyLink => 'Copy link';

  @override
  String get bucketYourPriority => 'Your priority';

  @override
  String get bucketNoVotes => 'No votes';

  @override
  String get bucketAverage => 'Average';

  @override
  String get bucketEveryoneHasVoted => 'Everyone has voted';

  @override
  String get bucketWaitingForOtherTravelers => 'Waiting for other travelers';

  @override
  String get bucketAddToItinerary => 'Add to itinerary';

  @override
  String get bucketRequestDeletion => 'Request deletion?';

  @override
  String get bucketCancel => 'Cancel';

  @override
  String get bucketContinue => 'Continue';

  @override
  String get bucketConfirmTheRequest => 'Confirm the request';

  @override
  String get bucketTypeDeleteToConfirm => 'Type DELETE to confirm.';

  @override
  String get bucketDelete => 'DELETE';

  @override
  String get bucketSendRequest => 'Send request';

  @override
  String get bucketRequestSentTheActivity => 'Request sent. The idea remains visible pending review.';

  @override
  String get bucketRequestFailedOrAlready => 'Request failed or already exists. Check your permissions.';

  @override
  String get bucketUnableToSaveThe => 'Unable to save the idea. Please try again.';

  @override
  String get bucketThisActivityAlreadyExists => 'This idea is already in the Bucket list.';

  @override
  String get bucketSignInToSave => 'Sign in to save the idea.';

  @override
  String get bucketYouDoNotHave => 'You do not have permission to create this idea.';

  @override
  String get bucketThisActivityNoLonger => 'This idea no longer exists. Refresh the Bucket list.';

  @override
  String get bucketTheActivityWasChanged => 'The idea was changed elsewhere. Refresh the Bucket list.';

  @override
  String get bucketSomeProtectedActivityInformation => 'Some protected information of the idea cannot be changed.';

  @override
  String get bucketSearchUnavailablePleaseRetry => 'Search unavailable. Please retry.';

  @override
  String get bucketUnableToLoadThis => 'Unable to load this place.';

  @override
  String get bucketNewActivity => 'New idea';

  @override
  String get bucketAddV2 => 'Add idea';

  @override
  String get bucketEmptyV2 => 'No ideas yet. Add the first thing you would like to do.';

  @override
  String get bucketMyVoteV2 => 'My vote';

  @override
  String get bucketGroupPriorityV2 => 'Group priority';

  @override
  String bucketPanelMyVote(String level) {
    return 'Your vote: $level';
  }

  @override
  String bucketPanelGroup(String level) {
    return 'Group priority: $level';
  }

  @override
  String sectionsSummaryBucketV2(int count, int members, int toVote) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ideas',
      one: '1 idea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members travellers',
      one: '1 traveller',
    );
    return '$_temp0 · $_temp1 · $toVote for you to vote';
  }

  @override
  String get bucketFindAPlace => 'Find a place';

  @override
  String get bucketSearchPlaces => 'Search places';

  @override
  String get bucketSearch => 'Search';

  @override
  String get bucketGoogleMapsPlaceLinked => 'Google Maps place linked';

  @override
  String get bucketRemovePlace => 'Remove place';

  @override
  String get bucketOpenMap => 'Open map';

  @override
  String get bucketActivityDetails => 'Idea details';

  @override
  String get bucketActivityName => 'Idea name *';

  @override
  String get bucketCityArea => 'City / area *';

  @override
  String get bucketCountry => 'Country *';

  @override
  String get bucketCategory => 'Category';

  @override
  String get bucketCustomCategoryOptional => 'Custom category (optional)';

  @override
  String get bucketDurationInMinutesOptional => 'Duration in minutes (optional)';

  @override
  String get bucketUsefulLinks => 'Useful links';

  @override
  String get bucketLink => 'Link';

  @override
  String get bucketRemoveLink => 'Remove link';

  @override
  String get bucketAddALink => 'Add a link';

  @override
  String get bucketNotesAndInformation => 'Notes and information';

  @override
  String get bucketNotes => 'Notes';

  @override
  String get bucketDelete2 => 'Delete';

  @override
  String get bucketActivityAlreadyExists => 'Idea already exists';

  @override
  String get bucketContinueEditing => 'Continue editing';

  @override
  String get bucketOpenExistingActivity => 'Open the existing idea';

  @override
  String get bucketSaving => 'Saving...';

  @override
  String get bucketSave => 'Save';

  @override
  String get bucketAttraction => 'Attraction';

  @override
  String get bucketArea => 'Area';

  @override
  String get bucketCity => 'City';

  @override
  String get bucketExperience => 'Experience';

  @override
  String get bucketEvent => 'Event';

  @override
  String get bucketOther => 'Other';

  @override
  String get bucketRequestsToReview => 'Requests to review';

  @override
  String get bucketDeletionRequests => 'Deletion requests';

  @override
  String get bucketNoReasonProvided => 'No reason provided';

  @override
  String get bucketReject => 'Reject';

  @override
  String get bucketApprove => 'Approve';

  @override
  String get bucketDeletePermanently => 'Delete permanently?';

  @override
  String get bucketRejectTheRequest => 'Reject the request?';

  @override
  String get bucketTheActivityWillRemain => 'The idea will remain in the Bucket list.';

  @override
  String get bucketDeletePermanently2 => 'Delete permanently';

  @override
  String get bucketConfirmRejection => 'Confirm rejection';

  @override
  String get bucketActivityDeleted => 'Idea deleted.';

  @override
  String get bucketRequestRejected => 'Request rejected.';

  @override
  String get bucketOperationNotCompletedRefresh => 'Operation not completed. Refresh and retry.';

  @override
  String get bucketEdit => 'Edit';

  @override
  String get bucketSearchActivityCityCategory => 'Search idea, city, category...';

  @override
  String get bucketLoadingActivities => 'Loading ideas...';

  @override
  String get bucketAll => 'All';

  @override
  String get bucketPriority => 'Priority';

  @override
  String get bucketVotes2 => 'Votes';

  @override
  String get bucketComplete => 'Complete';

  @override
  String get bucketPending => 'Pending';

  @override
  String get bucketMyVote => 'My vote';

  @override
  String get bucketVoted => 'Voted';

  @override
  String get bucketToVote => 'To vote';

  @override
  String get bucketSort => 'Sort';

  @override
  String get bucketGroupPriority => 'Group priority';

  @override
  String get bucketAverageVote => 'Average vote';

  @override
  String get bucketVoters => 'Voters';

  @override
  String get bucketName => 'Name';

  @override
  String get bucketCreationDate => 'Creation date';

  @override
  String get bucketSortDirection => 'Sort direction';

  @override
  String get bucketAscending => 'Ascending ↑';

  @override
  String get bucketDescending => 'Descending ↓';

  @override
  String get bucketResetFiltersAndSorting => 'Reset filters and sorting';

  @override
  String get bucketRefresh => 'Refresh';

  @override
  String get bucketFiltersAndSorting => 'Filters and sorting';

  @override
  String get bucketCards => 'Cards';

  @override
  String get bucketList => 'List';

  @override
  String get bucketDetails => 'Details';

  @override
  String get bucketCountingActivities => 'Counting ideas…';

  @override
  String get bucketFiltersApplyToLoaded => 'Filters apply to the ideas already shown: scroll to see more.';

  @override
  String get bucketNoResults => 'No results.';

  @override
  String get bucketLoadMoreActivities => 'Load more ideas';

  @override
  String get bucketThisGoogleMapsPlace => 'This Google Maps place is already in the Bucket List.';

  @override
  String get bucketAnActivityWithThe => 'An idea with the same name and city already exists.';

  @override
  String get bucketVoteNotSavedPlease => 'Vote not saved. Please retry.';

  @override
  String get sectionsContact => 'Contact';

  @override
  String sectionsContactTitle(String name) {
    return 'Contact $name';
  }

  @override
  String get sectionsExpense => 'Expense';

  @override
  String get sectionsExpenseCreate => 'Create expense';

  @override
  String get sectionsExpenseLinkExisting => 'Link existing expense';

  @override
  String get sectionsExpenseView => 'View expense';

  @override
  String get sectionsExpenseLinked => 'Expense linked.';

  @override
  String sectionsExpenseSplitCount(int count) {
    return 'split among $count people';
  }

  @override
  String get sectionsExpenseLinkError => 'Expense created but not linked: link it with “Link existing expense”.';

  @override
  String get sectionsExpensePickTitle => 'Choose a shared expense';

  @override
  String get sectionsExpensePickEmpty => 'There are no shared expenses to link.';

  @override
  String get sectionsExpenseLoadError => 'Could not load the expenses.';

  @override
  String get sectionsExpenseNotVisible => 'Linked expense not visible to you.';

  @override
  String sectionsExpenseLinkedTitle(String title) {
    return 'Expense: $title';
  }

  @override
  String get sectionsDateNone => 'no date';

  @override
  String get sectionsTimeNone => 'no time';

  @override
  String get sectionsClear => 'Remove';

  @override
  String get sectionsCost => 'Expected cost';

  @override
  String get sectionsCostCurrency => 'Currency';

  @override
  String get sectionsCostHint => 'Optional: it will be the starting amount of “Create expense”.';

  @override
  String sectionsCostEstimated(String amount) {
    return 'Expected cost: $amount';
  }

  @override
  String get sectionsAll => 'All';

  @override
  String get sectionsUpcoming => 'Upcoming';

  @override
  String get sectionsPast => 'Past';

  @override
  String get sectionsSortFirst => 'Earliest first';

  @override
  String get sectionsSortLast => 'Latest first';

  @override
  String get sectionsNoMatch => 'Nothing matches these filters.';

  @override
  String get sectionsStatusToBook => 'To book';

  @override
  String get sectionsStatusBooked => 'Booked';

  @override
  String get sectionsStatusCancelled => 'Cancelled';

  @override
  String get sectionsBlockStatus => 'Status';

  @override
  String get sectionsBlockNotes => 'Notes';

  @override
  String get sectionsBlockCost => 'Cost';

  @override
  String get sectionsNotes => 'Notes';

  @override
  String get sectionsLink => 'Link';

  @override
  String get sectionsBookingCode => 'Booking code';

  @override
  String sectionsBookingCodeValue(String code) {
    return 'Code: $code';
  }

  @override
  String get sectionsFormerMember => 'Former traveler';

  @override
  String sectionsErrRequired(String field) {
    return 'Fill in “$field”.';
  }

  @override
  String sectionsErrTooLong(int max) {
    return 'Text too long (at most $max characters).';
  }

  @override
  String get sectionsErrLink => 'The link must start with http:// or https:// and contain no spaces.';

  @override
  String get sectionsErrCost => 'Invalid expected cost: enter an amount above zero in the currency format.';

  @override
  String get sectionsErrMembers => 'At most 50 travelers.';

  @override
  String get sectionsErrExpense => 'Invalid linked expense.';

  @override
  String get sectionsErrPlace => 'Invalid place.';

  @override
  String get transportAdd => 'Add transport';

  @override
  String get transportEmpty => 'No transport yet: add the flights, trains, buses, ferries, rentals and transfers of the trip.';

  @override
  String get transportEditorNewTitle => 'New transport';

  @override
  String get transportEditorEditTitle => 'Edit transport';

  @override
  String get transportTypeFlight => 'Flight';

  @override
  String get transportTypeTrain => 'Train';

  @override
  String get transportTypeBus => 'Bus';

  @override
  String get transportTypeFerry => 'Ferry';

  @override
  String get transportTypeCarRental => 'Car rental';

  @override
  String get transportTypeTransfer => 'Transfer';

  @override
  String get transportTypeOther => 'Other';

  @override
  String get transportBlockType => 'Type and status';

  @override
  String get transportBlockRoute => 'From / to';

  @override
  String get transportBlockTimes => 'Departure and arrival';

  @override
  String get transportBlockService => 'Company, seats and passengers';

  @override
  String get transportBlockBooking => 'Booking';

  @override
  String get transportFrom => 'From (departure place)';

  @override
  String get transportTo => 'To (arrival place)';

  @override
  String get transportDepartureDay => 'Departure day';

  @override
  String get transportDepartureTime => 'Departure time';

  @override
  String get transportArrivalDay => 'Arrival day';

  @override
  String get transportArrivalTime => 'Arrival time';

  @override
  String get transportTimeZone => 'Time zone';

  @override
  String get transportTimeZoneNone => 'Not set';

  @override
  String get transportCarrier => 'Company';

  @override
  String get transportNumber => 'Number (flight, train…)';

  @override
  String get transportPassengers => 'Passengers';

  @override
  String get transportBookedVia => 'Booked on';

  @override
  String get transportBookingLink => 'Booking link';

  @override
  String transportDuration(String duration) {
    return 'Duration: $duration';
  }

  @override
  String transportSeatsValue(String seats) {
    return 'Seats: $seats';
  }

  @override
  String get transportStops => 'Stops';

  @override
  String get transportStopsNone => 'No stops';

  @override
  String transportStopNumber(int number) {
    return 'Stop $number';
  }

  @override
  String get transportStopPlace => 'Stop place';

  @override
  String get transportStopAdd => 'Add a stop';

  @override
  String get transportStopRemove => 'Remove the stop';

  @override
  String transportStopsValue(String stops) {
    return 'Stops: $stops';
  }

  @override
  String transportBookedViaValue(String name) {
    return 'Booked on $name';
  }

  @override
  String transportPassengersValue(String names) {
    return 'Passengers: $names';
  }

  @override
  String transportWarningTight(int minutes, String first, String second) {
    return 'Tight connection: $minutes min between “$first” and “$second”.';
  }

  @override
  String transportWarningOverlap(String first, String second) {
    return '“$first” arrives after “$second” leaves.';
  }

  @override
  String get transportWarningHint => 'Just a notice: check times and time zones.';

  @override
  String get transportErrArrival => 'The arrival cannot be before the departure.';

  @override
  String get transportErrTime => 'Invalid time.';

  @override
  String get transportErrTimeZone => 'Invalid time zone.';

  @override
  String get reservationAdd => 'Add booking';

  @override
  String get pasteTitle => 'Paste a confirmation';

  @override
  String get pasteButton => 'Paste a confirmation (text)';

  @override
  String get pasteIntro => 'Paste the text of the confirmation email. We read dates, times and codes: you check and save. No AI, nothing sent anywhere.';

  @override
  String get pasteField => 'Confirmation text';

  @override
  String get pasteFound => 'Found:';

  @override
  String pasteFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flights',
      one: '1 flight',
    );
    return '$_temp0';
  }

  @override
  String pasteCode(String code) {
    return 'code $code';
  }

  @override
  String pasteGoesTo(String section) {
    return 'It goes in $section.';
  }

  @override
  String get pasteNothing => 'I can\'t find dates, times or codes: you can fill it in by hand.';

  @override
  String get pasteSave => 'Check and save';

  @override
  String get pasteHikari => 'Let me show you how: five steps and you\'re done.';

  @override
  String get pasteIntroV2 => 'Paste the confirmation email or load the PDF. We read dates, times and codes: you check and save. No AI, nothing sent anywhere.';

  @override
  String get pasteStep1 => 'Open the confirmation email (Booking, airline, etc.).';

  @override
  String get pasteStep2 => 'Select all the text of the email (computer: Ctrl+A; phone: press and hold > Select all).';

  @override
  String get pasteStep3 => 'Copy (Ctrl+C or Copy).';

  @override
  String get pasteStep4 => 'Come back here and paste into the box (Ctrl+V, press and hold > Paste, or the Paste button).';

  @override
  String get pasteStep5 => 'Tap \"Check and save\": you see the fields found and fix them before saving.';

  @override
  String get pasteExampleTitle => 'Example of what we read';

  @override
  String get pasteExample => 'Booking ref: XK7P2Q\nAY1772 VCE 10:40 → HEL 14:45\nAY61 HEL 17:25 → HND 08:45+1';

  @override
  String get pasteFromClipboard => 'Paste';

  @override
  String get pasteClipboardEmpty => 'The browser won\'t let me read the clipboard: use Ctrl+V or press and hold > Paste.';

  @override
  String get pastePdf => 'Load a PDF';

  @override
  String get pastePdfNothing => 'I can\'t read the text of this PDF: open it, copy the text and paste it here.';

  @override
  String get noteAutoBadge => 'Automatic';

  @override
  String get noteAutoTaxiTitle => 'Addresses for the taxi';

  @override
  String get noteAutoTaxiSource => 'Updates by itself · from Stays';

  @override
  String get noteAutoEmergencyTitle => 'Emergency numbers';

  @override
  String get noteAutoEmergencySource => 'Updates by itself · from the trip country';

  @override
  String get noteAddEmpty => 'Empty note';

  @override
  String get noteAddEmptyHint => 'Write the title and text yourself';

  @override
  String get noteAddTemplate => 'From a template';

  @override
  String get noteAddTemplateHint => 'Useful info, phrases, contacts, to do';

  @override
  String get sectionsViewLine => 'Line';

  @override
  String transportLineStops(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop in $place',
      zero: 'direct',
    );
    return '$_temp0';
  }

  @override
  String transportLineCode(String code) {
    return 'Code $code';
  }

  @override
  String get transportLineOutbound => 'Outbound';

  @override
  String get transportLineReturn => 'Return';

  @override
  String get pasteHintShort => 'From the email: dates, times and codes, no AI';

  @override
  String get reservationEmpty => 'No bookings yet: add tickets, entries, tours and excursions.';

  @override
  String get reservationEditorNewTitle => 'New booking';

  @override
  String get reservationEditorEditTitle => 'Edit booking';

  @override
  String get reservationCategoryTicket => 'Ticket';

  @override
  String get reservationCategoryEntry => 'Entry';

  @override
  String get reservationCategoryTour => 'Tour';

  @override
  String get reservationCategoryExcursion => 'Excursion';

  @override
  String get reservationCategoryOther => 'Other';

  @override
  String get reservationBlockMain => 'Name, category and status';

  @override
  String get reservationBlockWhenWhere => 'When and where';

  @override
  String get reservationBlockBooking => 'Booking and participants';

  @override
  String get reservationName => 'Name';

  @override
  String get reservationDay => 'Day';

  @override
  String get reservationTime => 'Time';

  @override
  String get reservationPlace => 'Place';

  @override
  String get reservationLink => 'Booking link';

  @override
  String get reservationParticipants => 'Participants';

  @override
  String get reservationPolicy => 'Cancellation policy';

  @override
  String reservationParticipantsValue(String names) {
    return 'Participants: $names';
  }

  @override
  String reservationPolicyValue(String policy) {
    return 'Cancellation: $policy';
  }

  @override
  String get restaurantAdd => 'Add restaurant';

  @override
  String get restaurantEmpty => 'No restaurants yet: add places to eat and vote on them together.';

  @override
  String get restaurantEditorNewTitle => 'New restaurant';

  @override
  String get restaurantEditorEditTitle => 'Edit restaurant';

  @override
  String get restaurantStatusToTry => 'To try';

  @override
  String get restaurantStatusBooked => 'Booked';

  @override
  String get restaurantStatusTried => 'Tried';

  @override
  String get restaurantBlockPlace => 'Restaurant';

  @override
  String get restaurantBlockKind => 'Status, cuisine and price';

  @override
  String get restaurantBlockReservation => 'Reservation';

  @override
  String get restaurantName => 'Restaurant name';

  @override
  String get restaurantPhone => 'Phone';

  @override
  String get restaurantWebsite => 'Website';

  @override
  String get restaurantCuisine => 'Cuisine (e.g. ramen, sushi)';

  @override
  String get restaurantParty => 'People';

  @override
  String restaurantPartyValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String restaurantVotesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '1 vote',
      zero: 'No votes: choose yours',
    );
    return '$_temp0';
  }

  @override
  String get restaurantSortVotes => 'Most voted';

  @override
  String get restaurantSortName => 'By name';

  @override
  String get restaurantSortDate => 'By reservation';

  @override
  String get restaurantErrPhone => 'Invalid phone: use digits, spaces and + ( ) . / -';

  @override
  String get restaurantErrParty => 'People: enter a number from 1 to 100.';

  @override
  String get savedPlaceAdd => 'Save a place';

  @override
  String get savedPlaceEmpty => 'No saved places: search on Google or paste a Google Maps link.';

  @override
  String get savedPlaceEditorNewTitle => 'New saved place';

  @override
  String get savedPlaceEditorEditTitle => 'Edit saved place';

  @override
  String get savedPlaceBlockPlace => 'Place';

  @override
  String get savedPlaceBlockCategory => 'Category and notes';

  @override
  String get savedPlaceName => 'Place name';

  @override
  String get savedPlaceMapsLink => 'Google Maps link';

  @override
  String get savedPlaceMapsLinkHint => 'Optional: pasting the link fills the name and position when available.';

  @override
  String savedPlaceAddedBy(String name) {
    return 'Added by $name';
  }

  @override
  String get savedPlaceCategorySight => 'To see';

  @override
  String get savedPlaceCategoryFood => 'Food';

  @override
  String get savedPlaceCategoryShopping => 'Shopping';

  @override
  String get savedPlaceCategoryNature => 'Nature';

  @override
  String get savedPlaceCategoryNightlife => 'Nightlife';

  @override
  String get savedPlaceCategoryOther => 'Other';

  @override
  String get savedPlaceBlockVisit => 'Visit';

  @override
  String get savedPlacePriority => 'Priority';

  @override
  String get savedPlaceVisited => 'Visited';

  @override
  String get savedPlaceDay => 'Planned day';

  @override
  String get savedPlaceArea => 'Area';

  @override
  String get savedPlaceAreaHint => 'Neighbourhood or area, to group places close to each other.';

  @override
  String get savedPlaceMinutes => 'Visit time (minutes)';

  @override
  String get savedPlaceEntryPrice => 'Entry price per person';

  @override
  String get savedPlaceTickets => 'Tickets link';

  @override
  String get savedPlaceErrMinutes => 'Visit time: from 1 to 1440 minutes.';

  @override
  String get savedPlaceNoArea => 'No area';

  @override
  String get savedPlaceNoDay => 'No day';

  @override
  String get savedPlaceFilterTodo => 'To visit';

  @override
  String get savedPlaceFilterDone => 'Visited';

  @override
  String get savedPlaceSortPriority => 'Priority';

  @override
  String get savedPlaceGroupArea => 'By area';

  @override
  String get savedPlaceGroupDay => 'By day';

  @override
  String savedPlaceMinutesValue(String value) {
    return 'Visit: $value';
  }

  @override
  String savedPlaceEntryPriceValue(String value) {
    return 'Entry: $value per person';
  }

  @override
  String savedPlaceMinutesShort(int count) {
    return '$count min';
  }

  @override
  String savedPlaceHoursShort(int count) {
    return '$count h';
  }

  @override
  String get noteAdd => 'New note';

  @override
  String get noteEmpty => 'No notes: write reminders, checklists or the useful info of the trip.';

  @override
  String get noteEditorNewTitle => 'New note';

  @override
  String get noteEditorEditTitle => 'Edit note';

  @override
  String get noteBlockText => 'Note';

  @override
  String get noteBlockChecklist => 'Checklist';

  @override
  String get noteTitle => 'Title';

  @override
  String get noteBody => 'Text';

  @override
  String get noteShared => 'Shared';

  @override
  String get notePrivate => 'Private';

  @override
  String get notePinned => 'Pinned';

  @override
  String get notePrivateSwitch => 'Private note';

  @override
  String get notePrivateHint => 'Only its author can read it; the other travelers do not see it.';

  @override
  String get notePinnedSwitch => 'Pin to the top';

  @override
  String get noteItemHint => 'Checklist item';

  @override
  String get noteItemAdd => 'Add item';

  @override
  String noteChecklistProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get noteTemplateUseful => 'Use the “Useful info” template';

  @override
  String get noteTemplateUsefulTitle => 'Useful info';

  @override
  String get noteTemplateUsefulBody => 'Wi-Fi (network): \nWi-Fi password: \nStay address: \nEmergency number: 112\nEmbassy or consulate: \nTravel insurance: \nTaxi: ';

  @override
  String get noteErrChecklist => 'The checklist can have at most 100 items.';

  @override
  String get noteTemplatePhrases => 'Use the «Useful phrases» template';

  @override
  String get noteTemplatePhrasesTitle => 'Useful phrases';

  @override
  String get noteTemplatePhrasesBody => '# Useful phrases\n- Hello / Good morning: \n- Thank you: \n- Excuse me: \n- How much is it?: \n- Where is the toilet?: \n- The bill, please: \n- I\'m allergic to: \n- Help!: ';

  @override
  String get noteTemplateContacts => 'Use the «Contacts» template';

  @override
  String get noteTemplateContactsTitle => 'Contacts';

  @override
  String get noteTemplateContactsBody => '# Contacts\n- Emergency: 112\n- Embassy or consulate: \n- Accommodation: \n- Travel insurance: \n- Airline: \n- Taxi: \n- Contact at home: ';

  @override
  String get noteFormatTitle => 'Title (line starting with #)';

  @override
  String get noteFormatList => 'Bulleted list';

  @override
  String get noteFormatBold => 'Bold';

  @override
  String get noteBlockLink => 'Linked to';

  @override
  String get noteLinkNone => 'No linked element';

  @override
  String get noteLinkPick => 'Link';

  @override
  String get noteLinkRemove => 'Remove the link';

  @override
  String get noteLinkEmpty => 'No stay, transport, booking, restaurant or place in the trip.';

  @override
  String noteLinkedTo(String name, String section) {
    return 'Linked to $name ($section)';
  }

  @override
  String get shoppingTabItems => 'Shopping';

  @override
  String get shoppingTabPacking => 'Packing';

  @override
  String get shoppingAdd => 'Add item';

  @override
  String get shoppingEmpty => 'Nothing to buy yet: add gifts, souvenirs and things you need.';

  @override
  String get shoppingEditorNewTitle => 'New item';

  @override
  String get shoppingEditorEditTitle => 'Edit item';

  @override
  String get shoppingBlockItem => 'What and for whom';

  @override
  String get shoppingName => 'What';

  @override
  String get shoppingFor => 'For whom';

  @override
  String shoppingForValue(String name) {
    return 'For $name';
  }

  @override
  String get shoppingForText => 'For whom (written by you)';

  @override
  String get shoppingForTextHint => 'Also someone who is not travelling, e.g. «Grandma».';

  @override
  String get shoppingPriority => 'Priority';

  @override
  String shoppingBoughtBy(String name) {
    return 'Bought by $name';
  }

  @override
  String get shoppingWhere => 'Where (shop or area)';

  @override
  String get shoppingBought => 'Bought';

  @override
  String get shoppingToBuy => 'To buy';

  @override
  String get shoppingBudget => 'Estimated budget';

  @override
  String get shoppingPrice => 'Real price';

  @override
  String shoppingBudgetValue(String amount) {
    return 'Estimated budget: $amount';
  }

  @override
  String shoppingPriceValue(String amount) {
    return 'Real price: $amount';
  }

  @override
  String get packingAdd => 'Add to packing list';

  @override
  String get packingEmpty => 'The packing list is empty: add what to bring, per person or for everyone.';

  @override
  String get packingEditorNewTitle => 'New packing item';

  @override
  String get packingEditorEditTitle => 'Edit packing item';

  @override
  String get packingBlockItem => 'What to bring';

  @override
  String get packingFor => 'For whom (none = everyone)';

  @override
  String get packingForEveryone => 'For everyone';

  @override
  String get packingQuantity => 'Quantity';

  @override
  String get packingPacked => 'Packed';

  @override
  String get packingToPack => 'To pack';

  @override
  String get packingErrQuantity => 'Quantity: enter a number from 1 to 99.';

  @override
  String get memoryAdd => 'New memory';

  @override
  String get memoryEmpty => 'No memories yet: write the diary of each day or link the photo album.';

  @override
  String get memoryEditorNewTitle => 'New memory';

  @override
  String get memoryEditorEditTitle => 'Edit memory';

  @override
  String get memoryBlockKind => 'Kind of memory';

  @override
  String get memoryDiary => 'Day diary';

  @override
  String get memoryAlbum => 'Album';

  @override
  String get memoryViewDiary => 'Diary';

  @override
  String get memoryViewPhotos => 'Photos';

  @override
  String get memoryOpenDrive => 'Open the Drive folder';

  @override
  String get memoryEveningKicker => 'During the trip · every evening';

  @override
  String get memoryEveningTitle => 'Today\'s memory';

  @override
  String memoryEveningDay(int day, String date) {
    return 'Day $day · $date';
  }

  @override
  String get memoryEveningQuestion => 'How did today go?';

  @override
  String memoryEveningCount(int count, int max) {
    return '$count of $max characters';
  }

  @override
  String get memoryEveningRating => 'Rating of the day';

  @override
  String get memoryEveningPhotos => 'Add photos (they go in Drive)';

  @override
  String get memoryEveningSave => 'Save the memory';

  @override
  String get memoryDay => 'Day';

  @override
  String get memoryRating => 'How the day went';

  @override
  String get memoryMoment => 'The moment of the day (one sentence)';

  @override
  String get memoryText => 'Diary';

  @override
  String get memoryAlbumName => 'Album name';

  @override
  String get memoryAlbumLink => 'Album link';

  @override
  String get memoryAlbumHint => 'Photos stay in your service (Google Photos, iCloud…): only the link is saved here.';

  @override
  String get memoryOpenAlbum => 'Open the album';

  @override
  String memoryWrittenBy(String name) {
    return 'Written by $name';
  }

  @override
  String get memoryErrDate => 'Choose the day of the diary.';

  @override
  String get budgetExportTitle => 'Export expenses';

  @override
  String get budgetExportCsv => 'CSV for Excel';

  @override
  String get budgetExportPdf => 'PDF (print or save as PDF)';

  @override
  String get budgetExportError => 'Export failed. If a new tab should open, allow pop-ups for this site.';

  @override
  String get budgetExportExpenseColumns => 'Date|Expense|Category|Status|Type|Total|Currency|Paid by|Shares|Notes';

  @override
  String get budgetExportRefundColumns => 'Refund of the expense|From|To|Amount|Currency|Status';

  @override
  String get budgetExportTotalColumns => 'Currency|Total of the expenses';

  @override
  String get budgetExportPersonColumns => 'Person|Currency|Share|Paid';

  @override
  String get budgetExportPlanned => 'Planned';

  @override
  String get budgetExportOutstanding => 'To pay';

  @override
  String get budgetExportPaid => 'Paid';

  @override
  String get budgetExportCancelled => 'Cancelled';

  @override
  String get budgetExportPersonal => 'Personal';

  @override
  String get budgetExportShared => 'Shared';

  @override
  String get budgetExportPending => 'Pending';

  @override
  String get budgetExportConfirmed => 'Confirmed';

  @override
  String get budgetExportRejected => 'Rejected';

  @override
  String get budgetExportWrittenOff => 'Closed';

  @override
  String get uiEdit => 'Edit';

  @override
  String get uiCancel => 'Cancel';

  @override
  String formatZone(String offset) {
    return 'time zone $offset';
  }

  @override
  String get glossBucketList => 'Bucket list';

  @override
  String get glossAudit => 'Change log';

  @override
  String get glossDebtsAndRefunds => 'Balances and reimbursements';

  @override
  String get glossDebtsTitle => 'Open balances';

  @override
  String get glossCfrWhy => 'Only the inspiration for the Change log, not a rule for us.';

  @override
  String get glossBucketExists => 'This idea is already in the Bucket list.';

  @override
  String get glossBucketGone => 'This idea no longer exists. Refresh the Bucket list.';

  @override
  String get glossBucketChanged => 'The idea was changed elsewhere. Refresh the Bucket list.';

  @override
  String get glossBucketRemain => 'The idea will remain in the Bucket list.';

  @override
  String get glossBucketPlaceExists => 'This Google Maps place is already in the Bucket list.';

  @override
  String get uiConfirmAgain => 'Are you sure? This cannot be undone.';

  @override
  String get uiConfirmYes => 'Yes, confirm';

  @override
  String get filtersTitle => 'Filters';

  @override
  String filtersActive(int count) {
    return 'Filters ($count)';
  }

  @override
  String filtersActiveDot(int count) {
    return 'Filters · $count';
  }

  @override
  String filtersShown(int shown, int total) {
    return '$shown of $total';
  }

  @override
  String get filtersClear => 'Clear filters';

  @override
  String get filtersDone => 'Done';

  @override
  String get filtersSort => 'Order';

  @override
  String get sectionsFilterWhen => 'Period';

  @override
  String get sectionsFilterCategory => 'Category';

  @override
  String get sectionsFilterType => 'Type';

  @override
  String get restaurantFilterPrice => 'Price range';

  @override
  String get noteFilterVisibility => 'Visibility';

  @override
  String get allergenGluten => 'Gluten';

  @override
  String get allergenCrustaceans => 'Crustaceans';

  @override
  String get allergenEggs => 'Eggs';

  @override
  String get allergenFish => 'Fish';

  @override
  String get allergenPeanuts => 'Peanuts';

  @override
  String get allergenSoy => 'Soy';

  @override
  String get allergenMilk => 'Milk';

  @override
  String get allergenNuts => 'Tree nuts';

  @override
  String get allergenCelery => 'Celery';

  @override
  String get allergenMustard => 'Mustard';

  @override
  String get allergenSesame => 'Sesame';

  @override
  String get allergenSulphites => 'Sulphites';

  @override
  String get allergenLupin => 'Lupin';

  @override
  String get allergenMolluscs => 'Molluscs';

  @override
  String get dietVegetarian => 'Vegetarian';

  @override
  String get dietVegan => 'Vegan';

  @override
  String get dietHalal => 'Halal';

  @override
  String get dietKosher => 'Kosher';

  @override
  String get dietGlutenFree => 'Gluten free';

  @override
  String get restaurantBlockFood => 'Allergens and diet';

  @override
  String get restaurantAllergensHint => 'Allergens to tell the restaurant about (people\'s allergies are not saved).';

  @override
  String get restaurantAllergenNotes => 'Allergen note';

  @override
  String get restaurantDiets => 'Diet';

  @override
  String restaurantAllergensValue(String list) {
    return 'To tell: $list';
  }

  @override
  String get restaurantFilterAllergens => 'Allergens to tell';

  @override
  String get restaurantFilterYes => 'Yes';

  @override
  String get restaurantFilterNo => 'No';

  @override
  String get restaurantTriedRating => 'Rating after trying it';

  @override
  String get restaurantTriedNote => 'How it was';

  @override
  String get restaurantErrRating => 'Rating: from 1 to 5 stars.';

  @override
  String get sectionsHours => 'Hours and prices';

  @override
  String get sectionsHoursNone => 'Google has no opening hours for this place.';

  @override
  String get sectionsHoursError => 'Can\'t read the opening hours now. Try again later.';

  @override
  String get sectionsHoursSource => 'Google hours and prices, read now and not saved: check them on the place\'s website.';

  @override
  String sectionsClosedDay(String date) {
    return 'Warning: it looks closed on $date.';
  }

  @override
  String sectionsClosedTime(String date, String time) {
    return 'Warning: it looks closed on $date at $time.';
  }

  @override
  String sectionsGooglePrice(String range) {
    return 'Indicative price on Google: $range';
  }

  @override
  String sectionsGooglePriceConverted(String range) {
    return 'About $range at today\'s rate';
  }

  @override
  String get placesPhotoOpen => 'Open the photos';

  @override
  String get placesPhotoShow => 'Show photo';

  @override
  String get placesGoogleMark => 'Google Maps';

  @override
  String get tripMoreChecklists => 'Checklists';

  @override
  String get tripMoreChecklistsSubtitle => 'Packing, documents and things not to forget';

  @override
  String get checklistTitle => 'Checklists';

  @override
  String get checklistAdd => 'New checklist';

  @override
  String get checklistEmpty => 'No checklists yet: start from a ready template like Packing.';

  @override
  String get checklistTplPacking => 'Packing';

  @override
  String get checklistTplDocuments => 'Documents';

  @override
  String get checklistTplBeforeTrip => 'Before leaving';

  @override
  String get checklistTplLeavingHome => 'Before leaving home';

  @override
  String get checklistTplHealth => 'Medicines and hygiene';

  @override
  String get checklistTplElectronics => 'Electronics';

  @override
  String get checklistTplEmpty => 'Empty';

  @override
  String get checklistCatClothes => 'Clothes';

  @override
  String get checklistCatBathroom => 'Bathroom';

  @override
  String get checklistCatAccessories => 'Accessories';

  @override
  String get checklistCatDocuments => 'Documents';

  @override
  String get checklistCatTodo => 'To do';

  @override
  String get checklistCatHome => 'Home';

  @override
  String get checklistCatMedicines => 'Medicines';

  @override
  String get checklistCatHygiene => 'Hygiene';

  @override
  String get checklistCatElectronics => 'Electronics';

  @override
  String get checklistCatGeneral => 'General';

  @override
  String get checklistItemsClothes => 'T-shirts|Trousers|Underwear|Socks|Pyjamas|Sweater|Jacket|Comfortable shoes';

  @override
  String get checklistItemsBathroom => 'Toothbrush and toothpaste|Deodorant|Shampoo|Sunscreen|Comb';

  @override
  String get checklistItemsAccessories => 'Sunglasses|Water bottle|Day backpack|Umbrella';

  @override
  String get checklistItemsDocuments => 'ID card or passport|Driving licence|Health card|Tickets|Bookings|Travel insurance|Payment cards|Cash';

  @override
  String get checklistItemsBeforeTrip => 'Online check-in|Check document expiry dates|Tell the bank|Download maps|Change some currency|Pack the suitcase|Save the bookings';

  @override
  String get checklistItemsLeavingHome => 'Turn off the gas|Switch off the lights|Unplug devices|Close the windows|Take out the rubbish|Water the plants|Lock the door';

  @override
  String get checklistItemsMedicines => 'Usual medicines|Painkiller|Plasters|Disinfectant|Antihistamine';

  @override
  String get checklistItemsHygiene => 'Hand sanitiser|Tissues|Sanitary pads';

  @override
  String get checklistItemsElectronics => 'Phone charger|Power bank|Plug adapter|Headphones|Cables|Camera';

  @override
  String get checklistTplAfterTrip => 'After the trip';

  @override
  String get checklistItemsAfterTrip => 'Download the photos to the trip folder|Settle the accounts|Wash the clothes|Write the memories|Give back what was lent';

  @override
  String get checklistTplReturnPacking => 'Return suitcase';

  @override
  String get checklistPhaseBefore => 'Before';

  @override
  String get checklistPhaseAfter => 'After';

  @override
  String get checklistBeforeColumn => 'Before';

  @override
  String get checklistReturnColumn => 'Return';

  @override
  String checklistMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missing',
      one: '1 missing',
    );
    return '$_temp0';
  }

  @override
  String get checklistBoughtTitle => 'Bought on the trip · from Shopping';

  @override
  String get checklistReturnHint => 'On the way back I show you what you had packed (Before column) and add what you bought on the trip.';

  @override
  String get checklistEditTitle => 'Edit checklist';

  @override
  String get checklistTemplate => 'Start from a template';

  @override
  String get checklistBlockList => 'List';

  @override
  String get checklistPrivate => 'Personal list';

  @override
  String get checklistPrivateHint => 'Only its author can see it.';

  @override
  String get checklistPersonal => 'Personal';

  @override
  String checklistDoneOf(int done, int total) {
    return '$done of $total';
  }

  @override
  String checklistProgress(int done, int total, int percent) {
    return '$done of $total · $percent%';
  }

  @override
  String get checklistImport => 'Import the packing list';

  @override
  String checklistImportText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Shopping still has $count items of the old packing list: import them here as a checklist.',
      one: 'Shopping still has 1 item of the old packing list: import it here as a checklist.',
    );
    return '$_temp0';
  }

  @override
  String get checklistImported => 'Packing list imported into the checklists.';

  @override
  String get checklistQuantityHint => 'no.';

  @override
  String get checklistDeleteEntry => 'Delete the item?';

  @override
  String get checklistEntry => 'Item';

  @override
  String get checklistAssignee => 'Assigned to';

  @override
  String get checklistAddEntry => 'Add an item';

  @override
  String get checklistAddCategory => 'Add a category';

  @override
  String get checklistTodo => 'To do';

  @override
  String get checklistDone => 'Done';

  @override
  String get checklistReset => 'Clear the ticks';

  @override
  String get checklistDuplicate => 'Duplicate the list';

  @override
  String get checklistDuplicated => 'List duplicated.';

  @override
  String checklistCopyOf(String title) {
    return '$title (copy)';
  }

  @override
  String get checklistPrint => 'Print';

  @override
  String get checklistExport => 'Export CSV';

  @override
  String get checklistCsvColumns => 'Category|Item|Quantity|Person|Done';

  @override
  String get transportBlockExtras => 'Seats, check-in and rental';

  @override
  String get transportSeatLetter => 'Letter or coach';

  @override
  String get transportSeatNumber => 'Seat';

  @override
  String get transportCheckInHours => 'Online check-in: hours before departure';

  @override
  String get transportCheckInHoursFlight => 'Online check-in: hours before (empty = 24)';

  @override
  String get transportCheckInLink => 'Check-in link';

  @override
  String get transportAirportMinutes => 'Arrive early: minutes';

  @override
  String get transportAirportMinutesFlight => 'Be at the airport: minutes before (empty = 120)';

  @override
  String get transportFuel => 'Fuel (e.g. full to full)';

  @override
  String get transportDeductible => 'Deductible';

  @override
  String transportLayover(String duration) {
    return 'Layover of $duration';
  }

  @override
  String transportLayoverAt(String duration, String place) {
    return 'Layover of $duration in $place';
  }

  @override
  String transportCheckInOpensIn(String duration) {
    return 'Check-in opens in $duration';
  }

  @override
  String transportCheckInOpensOn(String date) {
    return 'Check-in open from $date';
  }

  @override
  String get transportCheckInOpen => 'Online check-in open';

  @override
  String transportAirportBy(String time) {
    return 'Be at the airport by $time';
  }

  @override
  String transportFuelValue(String value) {
    return 'Fuel: $value';
  }

  @override
  String transportDeductibleValue(String value) {
    return 'Deductible: $value';
  }

  @override
  String get transportFlightStatus => 'Flight status';

  @override
  String get transportErrExtras => 'Check seats, check-in hours (0-168) and minutes (0-600).';

  @override
  String get reservationBlockTickets => 'Tickets';

  @override
  String get reservationBookBy => 'Book by';

  @override
  String get reservationHolder => 'Booking holder';

  @override
  String get reservationTickets => 'Number of tickets';

  @override
  String get reservationTicketCode => 'Ticket code';

  @override
  String get reservationTicketCodeHint => 'Text or code of the ticket: it is shown as a QR code. No file is uploaded.';

  @override
  String get reservationShowTicket => 'Show ticket';

  @override
  String reservationBookByValue(String date) {
    return 'Book by $date';
  }

  @override
  String reservationHolderValue(String name) {
    return 'Holder: $name';
  }

  @override
  String reservationTicketsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets',
      one: '1 ticket',
    );
    return '$_temp0';
  }

  @override
  String get reservationErrTickets => 'Tickets: enter a number from 1 to 99.';

  @override
  String get staysExpenseCreate => 'Create expense';

  @override
  String get staysExpenseLinkExisting => 'Link an existing expense';

  @override
  String staysExpenseLinkedTitle(String title) {
    return 'Linked expense: $title';
  }

  @override
  String get staysExpenseView => 'View expense';

  @override
  String get staysExpenseNotVisible => 'Linked expense (not visible to you or deleted).';

  @override
  String get staysExpenseLinked => 'Expense linked to the accommodation.';

  @override
  String get staysExpenseLinkError => 'The expense was created but not linked to the accommodation. Use \"Link an existing expense\" to link it.';

  @override
  String get staysExpensePickTitle => 'Choose a shared expense';

  @override
  String get staysExpensePickEmpty => 'No shared expense available.';

  @override
  String get staysExpenseLoadError => 'Unable to load the expenses.';

  @override
  String get createTripDatesV2 => 'Trip dates';

  @override
  String get createTripDatesPickV2 => 'Choose departure and return';

  @override
  String get createTripMissingName => 'The trip name is missing.';

  @override
  String get createTripMissingDates => 'Departure and return dates are missing.';

  @override
  String get createTripMissingDestination => 'The destination is missing.';

  @override
  String get createTripMissingCurrency => 'The currency is missing.';

  @override
  String get createTripSearchPlace => 'Search a city or a country';

  @override
  String get createTripManualHikari => 'Google is not answering right now. Write the destination by hand: the trip is created all the same.';

  @override
  String get createTripManualField => 'Write the destination by hand';

  @override
  String get createTripManualUse => 'Use this destination';

  @override
  String get createTripManualOpen => 'Can\'t find it? Write it by hand';

  @override
  String get createTripChangePlace => 'Change';

  @override
  String get createTripReadyHikari => 'The trip is ready! From here you can invite your companions or add the first stay.';

  @override
  String get pasteHintShortV2 => 'From the email: dates, times and codes';

  @override
  String get createTripStorageSectionV2 => 'Trip archive';

  @override
  String get createTripStorageSubtitleV2 => 'For now you can connect Google Drive.';

  @override
  String get mapProblemHikariV2 => 'The map does not open right now. The rest of the trip works and Directions still opens Google Maps.';

  @override
  String get auditFieldZoneV2 => 'Area';

  @override
  String get auditFieldQuantityV2 => 'Quantity';

  @override
  String get auditFieldCategoryV2 => 'Type';

  @override
  String get auditFieldPlaceV2 => 'Place';

  @override
  String get auditFieldPhoneV2 => 'Phone';

  @override
  String get auditFieldLinkV2 => 'Website';

  @override
  String get auditFieldDescriptionV2 => 'Description';

  @override
  String get auditFieldDayV2 => 'Day';

  @override
  String get auditFieldRatingV2 => 'Rating';

  @override
  String get auditFieldNumberV2 => 'Number';

  @override
  String get sectionsExpenseLinkedShort => 'Linked expense';

  @override
  String get itineraryOutsideTripDates => 'Outside the trip dates';

  @override
  String transportCheckInOpensOnV2(String date) {
    return 'Check-in opens on $date';
  }

  @override
  String get auditFieldPaidByV2 => 'Paid by';

  @override
  String get auditFieldAssignedV2 => 'Assigned to';

  @override
  String get auditNobodyV2 => 'nobody';

  @override
  String get auditBoughtV2 => 'Marked as bought';

  @override
  String get auditNotBoughtV2 => 'Unmarked as bought';

  @override
  String get auditDoneV2 => 'Marked as done';

  @override
  String get auditNotDoneV2 => 'Unmarked as done';

  @override
  String get auditVisitedV2 => 'Marked as visited';

  @override
  String get auditNotVisitedV2 => 'Unmarked as visited';

  @override
  String get auditChangedV2 => 'changed';

  @override
  String get auditRemovedV2 => 'removed';

  @override
  String auditChangeSetV2(String field, String value) {
    return '$field: $value';
  }

  @override
  String auditChangeFromToV2(String field, String before, String after) {
    return '$field: from $before to $after';
  }

  @override
  String get auditRevertedV2 => 'Changed and put back right away.';

  @override
  String get auditOtherDetailsV2 => 'Other details changed.';

  @override
  String auditKindV2(String section) {
    String _temp0 = intl.Intl.selectLogic(
      section,
      {
        'transports': 'the transport',
        'reservations': 'the booking',
        'restaurants': 'the restaurant',
        'savedPlaces': 'the place',
        'notes': 'the note',
        'shoppingItems': 'the purchase',
        'checklists': 'the checklist',
        'memories': 'the memory',
        'itinerary': 'the stop',
        'other': 'the item',
      },
    );
    return '$_temp0';
  }

  @override
  String auditSentenceV2(String action, String name, String kind, String item) {
    String _temp0 = intl.Intl.selectLogic(
      action,
      {
        'create': '$name added $kind “$item”',
        'delete': '$name deleted $kind “$item”',
        'other': '$name changed $kind “$item”',
      },
    );
    return '$_temp0';
  }

  @override
  String get auditIntroV2 => 'Private notes and checklists never appear.';

  @override
  String get staysStepDatesV2 => 'Dates';

  @override
  String get staysStepTypeV2 => 'Type and status';

  @override
  String get staysMissingPlaceV2 => 'The name of the stay is missing.';

  @override
  String get staysStepsHikariV2 => 'Search the place on Google or just write its name: add the rest whenever you like.';

  @override
  String get staysArriveV2 => 'Arrival';

  @override
  String get staysLeaveV2 => 'Departure';

  @override
  String get staysTimeAddV2 => 'Add the time';

  @override
  String get noteEmptyAutoV2 => 'Above are the ready-made notes of the trip. The notes you write appear here.';

  @override
  String get speseEvenGroupV2 => 'You are all square with each other';

  @override
  String get b6OutstandingSuppliersV2 => 'Still to pay to suppliers';

  @override
  String sectionsSummaryShoppingV2(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things',
      one: '1 thing',
    );
    return '$_temp0 · $other bought';
  }

  @override
  String sectionsSummaryBucketH(int count, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ideas',
      one: '1 idea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members travellers',
      one: '1 traveller',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String sectionsBookedThroughH(String name) {
    return 'Through $name';
  }

  @override
  String get tripCoverEndedJ => 'Finished';

  @override
  String get mapEmptyHikariJ => 'There are no places on the map yet. Add a stay, a restaurant or a place to see and it shows up here.';

  @override
  String transportZoneAheadK(String value) {
    return '$value ahead';
  }

  @override
  String transportZoneBehindK(String value) {
    return '$value behind';
  }

  @override
  String transportZoneHoursK(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get itineraryFieldTimeK => 'Time (optional)';

  @override
  String get itineraryFieldEndTimeK => 'End (optional)';

  @override
  String itineraryDayNumberK2(int number) {
    return 'Day $number';
  }

  @override
  String itineraryMapDayCountK2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop',
      zero: 'no stops',
    );
    return '$_temp0';
  }

  @override
  String speseOutsideDatesA(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses are outside the trip dates: they still count in the totals.',
      one: '1 expense is outside the trip dates: it still counts in the totals.',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideA(String what) {
    return 'With the new dates $what stay outside. Nothing is lost: you can move them whenever you like.';
  }

  @override
  String tripDatesOutsideStopsA(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideExpensesA(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses',
      one: '1 expense',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideAndA(String a, String b) {
    return '$a and $b';
  }

  @override
  String get tripDatesOutsideTitleA => 'Something stays outside the dates';

  @override
  String get tripDatesOutsideSaveA => 'Save the dates';

  @override
  String get tripNotFoundTitleB => 'This trip no longer exists';

  @override
  String get tripNotFoundBodyB => 'It may have been deleted, or you are no longer part of the group.';

  @override
  String get tripNotFoundBackB => 'Back to trips';

  @override
  String get mapEmptyAddC => 'Add a place';

  @override
  String get tripHomeBucketIdeasG => 'saved ideas';

  @override
  String itineraryPartStopG(String place) {
    return 'Stopover: $place';
  }

  @override
  String itineraryEmptyDaysShortG(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days still free',
      one: '1 day still free',
    );
    return '$_temp0';
  }

  @override
  String get tripsEmptyGroupG => 'No trips in this group.';

  @override
  String get tripsEmptyGroupAllG => 'Show all';

  @override
  String get mapZoomInL => 'Zoom in';

  @override
  String get mapZoomOutL => 'Zoom out';

  @override
  String sectionsLinkNthL(String n) {
    String _temp0 = intl.Intl.selectLogic(
      n,
      {
        '1': 'first link',
        '2': 'second link',
        '3': 'third link',
        '4': 'fourth link',
        'other': 'another link',
      },
    );
    return '$_temp0';
  }

  @override
  String get tripRolesTitle => 'Roles and permissions';

  @override
  String get tripRolesSubtitle => 'What everyone can do in the trip';

  @override
  String get tripRolesOrganizer => 'Organiser';

  @override
  String get tripRolesEditor => 'Can edit';

  @override
  String get tripRolesViewer => 'Read only';

  @override
  String get tripRolesOneOrganizer => 'A trip always has one organiser. They can pass the role to someone else before leaving.';

  @override
  String get tripRolesActView => 'See the whole trip';

  @override
  String get tripRolesActAddEdit => 'Add and edit items';

  @override
  String get tripRolesActDeleteOwn => 'Delete own items';

  @override
  String get tripRolesActDeleteOthers => 'Delete items of others';

  @override
  String get tripRolesActAddExpense => 'Add expenses';

  @override
  String get tripRolesActDecide => 'Decide changes to expenses';

  @override
  String get tripRolesActInvite => 'Invite people';

  @override
  String get tripRolesActRoles => 'Change roles';

  @override
  String get tripRolesActSettings => 'Trip settings';

  @override
  String get tripRolesActClose => 'Close or delete the trip';

  @override
  String get tripRolesActExport => 'Export the report';

  @override
  String get tripRolesYes => 'Yes';

  @override
  String get tripRolesNo => 'No';

  @override
  String get tripRolesOpen => 'Roles and permissions';

  @override
  String tripRolesChooseTitle(String name) {
    return 'Role of $name';
  }

  @override
  String get tripRolesChanged => 'Role changed.';

  @override
  String get tripRolesPass => 'Pass the organiser role';

  @override
  String tripRolesPassConfirm(String name) {
    return '$name will become the organiser and you will be able to edit. Continue?';
  }

  @override
  String tripRolesPassed(String name) {
    return 'The organiser is now $name.';
  }

  @override
  String get tripRolesError => 'The role could not be changed. Try again.';

  @override
  String get driveUploadAdd => 'Add a file (photo or PDF)';

  @override
  String get driveUploadBusy => 'Uploading to Drive…';

  @override
  String get driveUploadDone => 'File uploaded to the trip Drive folder.';

  @override
  String get driveUploadFailedTitle => 'Upload failed';

  @override
  String get driveUploadFailedBody => 'The file did not reach Drive. You can try again, or paste the file link by hand: everything else is saved anyway.';

  @override
  String get driveUploadRetry => 'Try again';

  @override
  String get driveUploadPasteLink => 'Paste a link';

  @override
  String get driveUploadLinkOnce => 'Link the folder once: in Settings › Drive folder choose the folder with Google Drive. From then on files upload from here; for now paste the link.';

  @override
  String get driveUploadKeepsFiles => 'Files you uploaded to the Drive folder stay there: the app does not delete them.';

  @override
  String get readableLinksOpen => 'Invites and links';

  @override
  String get readableLinksSubtitle => 'Invite link and read-only link';

  @override
  String get readableLinksInviteTitle => 'Invite link';

  @override
  String get readableLinksInviteHint => 'Whoever opens the link asks to join. You decide whether to approve.';

  @override
  String get readableLinksCopy => 'Copy';

  @override
  String get readableLinksCopied => 'Link copied.';

  @override
  String get readableLinksApprove => 'Approve';

  @override
  String get readableLinksReject => 'Reject';

  @override
  String get readableLinksViewTitle => 'Read-only link';

  @override
  String get readableLinksViewHint => 'Opens without an account. Expenses and notes are never in it.';

  @override
  String get readableLinksPartItinerary => 'Itinerary';

  @override
  String get readableLinksPartStays => 'Stays and transport';

  @override
  String get readableLinksPartBucket => 'Bucket list';

  @override
  String get readableLinksPartCodes => 'Booking codes';

  @override
  String get readableLinksCreateView => 'Create the link';

  @override
  String get readableLinksNewView => 'New link with these parts';

  @override
  String get readableLinksDisable => 'Turn off link';

  @override
  String get readableLinksOffTitle => 'Turn off the link?';

  @override
  String get readableLinksOffBody => 'People with this link will not be able to use it any more.';

  @override
  String get readableLinksError => 'That did not work. Try again.';

  @override
  String get readableInviteTitle => 'Trip invite';

  @override
  String get readableInviteBody => 'Ask to join: the organiser gets the request and approves you.';

  @override
  String get readableInviteAsk => 'Ask to join';

  @override
  String get readableInviteLogin => 'Sign in to ask to join';

  @override
  String readableInviteSent(String name) {
    return 'Request sent for “$name”. When the organiser approves you, the trip shows up among yours.';
  }

  @override
  String get readableInviteNotFound => 'This invite does not exist or is no longer active.';

  @override
  String get readableInviteAlready => 'You are already in this trip.';

  @override
  String get readableInviteTooMany => 'Too many attempts. Try again in an hour.';

  @override
  String get tripViewTitle => 'Read-only trip';

  @override
  String get tripViewNotFound => 'This link does not exist or was turned off.';

  @override
  String get tripViewEmpty => 'Nothing to show.';

  @override
  String get tripSettingsDrive => 'Drive folder';

  @override
  String get tripSettingsDriveShort => 'Open, link or change the trip folder';

  @override
  String get exportPartBucket => 'Things to do, with the city';

  @override
  String get exportPartChecklists => 'Shared lists, with the items already done';

  @override
  String get exportPartNotes => 'Shared notes (not the private ones)';

  @override
  String get exportPdfBucketTitle => 'Bucket list';

  @override
  String get noteAutoTaxiJapanese => 'この住所までお願いします。\n(Kono jūsho made onegaishimasu: please take me to this address)';

  @override
  String get noteAutoPhrasesJpTitle => 'Useful Japanese phrases';

  @override
  String get noteAutoPhrasesJpBody => 'こんにちは (Konnichiwa): Hello, good afternoon\nありがとうございます (Arigatō gozaimasu): Thank you\nすみません (Sumimasen): Excuse me / Sorry\nいくらですか？ (Ikura desu ka?): How much is it?\nトイレはどこですか？ (Toire wa doko desu ka?): Where is the toilet?\nお会計お願いします (Okaikei onegaishimasu): The bill, please\n英語のメニューはありますか？ (Eigo no menyū wa arimasu ka?): Do you have an English menu?\n助けてください！ (Tasukete kudasai!): Help!';

  @override
  String get noteAutoPhrasesJpSource => 'Shown on trips to Japan · written by hand';

  @override
  String get checklistEmpty210 => 'No checklists yet: tap + and pick a ready template, like Packing.';

  @override
  String get bucketAdd210 => 'Add idea';

  @override
  String transportAirportBy210(String time) {
    return 'Be at the airport by $time';
  }

  @override
  String sectionsSummaryShopping210(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0 · $other bought';
  }

  @override
  String get itineraryBlockWhatQ => 'What are you doing?';

  @override
  String get itineraryBlockWhenQ => 'When?';

  @override
  String get itineraryBlockWhereQ => 'Where?';

  @override
  String get sectionsBlockCostQ => 'Roughly how much?';

  @override
  String get sectionsBlockStatusQ => 'Where are you at?';

  @override
  String get transportBlockTypeQ => 'How are you travelling?';

  @override
  String get transportBlockRouteQ => 'From where to where?';

  @override
  String get transportBlockTimesQ => 'When do you leave and arrive?';

  @override
  String get transportBlockServiceQ => 'Who are you travelling with?';

  @override
  String get transportBlockBookingQ => 'Already booked?';

  @override
  String get reservationBlockMainQ => 'What did you book?';

  @override
  String get reservationBlockWhenWhereQ => 'When and where?';

  @override
  String get reservationBlockBookingQ => 'Who is coming, and with which code?';

  @override
  String get restaurantBlockPlaceQ => 'Find the restaurant';

  @override
  String get restaurantBlockKindQ => 'What kind of place?';

  @override
  String get restaurantBlockReservationQ => 'Already booked?';

  @override
  String get savedPlaceBlockPlaceQ => 'Find the place';

  @override
  String get savedPlaceBlockCategoryQ => 'What kind of place?';

  @override
  String get savedPlaceBlockVisitQ => 'When are you going?';

  @override
  String get shoppingBlockItemQ => 'What are you buying, and for whom?';

  @override
  String get packingBlockItemQ => 'What are you bringing?';

  @override
  String get memoryBlockKindQ => 'What kind of memory?';

  @override
  String get noteBlockTextQ => 'What do you want to write?';

  @override
  String get checklistBlockListQ => 'Which list?';

  @override
  String get readableLinksWhatShows => 'What is shown';

  @override
  String get budgetReceiptTitle => 'Receipt';

  @override
  String get budgetReceiptNote => 'The receipt does not change the amounts: nobody needs to approve it.';

  @override
  String get budgetReceiptSaveLink => 'Save the link';

  @override
  String get budgetReceiptOpen => 'Open';

  @override
  String get budgetReceiptRemove => 'Remove';

  @override
  String get budgetReceiptRemoveTitle => 'Remove the receipt?';

  @override
  String get budgetReceiptRemoveBody => 'The expense does not change. The file stays in the Drive folder: the app only removes the link.';

  @override
  String get budgetReceiptSaved => 'Receipt saved';

  @override
  String get budgetReceiptRemoved => 'Receipt removed';

  @override
  String get budgetReceiptFailed => 'Could not save the receipt. Try again.';

  @override
  String get budgetReceiptInvalid => 'The link must start with https://';

  @override
  String budgetHistReceiptAdded(String actor) {
    return '$actor added the receipt';
  }

  @override
  String budgetHistReceiptRemoved(String actor) {
    return '$actor removed the receipt';
  }

  @override
  String get drivePickIntroTitle => 'Choose the trip folder';

  @override
  String drivePickIntroBody(String folder) {
    return 'Only the first time: in Google Drive select “$folder” and, if you see them, Spese, Ricordi and Prenotazioni. Then the app can put your files there.';
  }

  @override
  String get drivePickIntroGo => 'Choose';

  @override
  String get drivePickTitle => 'Choose the trip folder (only the first time)';

  @override
  String get driveWrongFolderTitle => 'That is not the trip folder';

  @override
  String driveWrongFolderBody(String folder) {
    return 'Choose “$folder”, the folder the organiser shared with you. If you cannot see it, ask them to share it.';
  }

  @override
  String get driveChooseAgain => 'Choose again';

  @override
  String get driveConnectButton => 'Link the folder (once)';

  @override
  String get driveConnectDone => 'Folder linked: from now on files upload from here.';

  @override
  String get driveConnectFailed => 'Could not link the folder. Try again, or paste a link.';

  @override
  String get driveShareTitle => 'Share the folder';

  @override
  String get driveShareSubtitle => 'Drive opens: tap Share and give the other travellers the Editor role.';

  @override
  String get driveShareEmails => 'In Drive, people sharing a folder can see each other’s email. The app does not change permissions by itself and shows no emails.';

  @override
  String get driveShareFailed => 'Could not prepare the folder. Try again.';

  @override
  String get privacyLinksTitle => 'Links, attempts and Drive files';

  @override
  String get privacyLinksSubtitle => 'What is saved with invites, read-only links and uploaded files.';

  @override
  String get privacyLinksInviteTitle => 'Invite links, join requests and read-only links';

  @override
  String get privacyLinksInvite => 'The organiser of a trip can create an easy-to-read invite link (for example /invito/giappone-2027-volpe-blu). Whoever opens it must sign in with a verified email account and can ask to join. We save the link (trip, who created it, when, whether it is active) and the request (trip, identifier of the person asking, link used, when). The organiser only sees the username of the person asking and decides whether to let them in. The link does not expire: the organiser can regenerate it (the old one stops working) or revoke it.';

  @override
  String get privacyLinksView => 'The organiser can also create a read-only link (for example /vedi/giappone-2027-luna-verde-42), which opens without an account. Whoever opens it only sees the trip name, destination and dates and the parts the organiser chose: itinerary, stays and transport, bucket list and, only if the organiser turns them on, booking codes. They never see expenses, notes, checklists, memories, door codes, Wi-Fi, guests, or the names, usernames or emails of the travellers. The organiser can turn the link off at any time.';

  @override
  String get privacyLinksAttemptsTitle => 'Wrong-attempt counter';

  @override
  String get privacyLinksAttempts => 'To stop someone from guessing links by trying many of them, we count wrong attempts: after 10 attempts in one hour, further attempts are stopped for the rest of the hour. We do not save your identifier or your IP address, only a fingerprint (SHA-256 hash) of one of them, from which the value cannot be recovered, together with the number of attempts and the time of the first one. This data deletes itself: it expires 24 hours after the last wrong attempt and Firestore usually removes it within the following 24 hours.';

  @override
  String get privacyLinksDriveTitle => 'Files uploaded to Google Drive';

  @override
  String get privacyLinksDrive => 'When you use \"Add a file\" (for example the receipt of an expense), the file goes from your browser straight to Google Drive, into the trip folder: it does not pass through Amaterasu\'s servers or Firebase. The app only asks Google for permission to see the files and folders it creates or that you choose (drive.file) and saves only the link to the file and the ids of the trip folders. Sharing the folder happens in Google Drive, where participants can see each other\'s emails: the app does not change permissions and shows no emails.';

  @override
  String get speseStepWho => 'Who paid?';

  @override
  String get speseStepSplit => 'How is it split?';

  @override
  String get speseKind => 'Type';

  @override
  String get speseStatus => 'Status';

  @override
  String get speseReceiptLink => 'Receipt link';

  @override
  String get speseReceiptHelp => 'Optional: the link to the file in the trip Drive folder.';

  @override
  String tripPrivacyInviteLinkTap(String status) {
    return 'Status: $status. Tap to create, copy, regenerate or revoke the link.';
  }

  @override
  String get tripRolesAboutOrganizer => 'Organiser: does everything, including inviting people, changing roles and settings, closing or deleting the trip. There is only one.';

  @override
  String get tripRolesAboutEditor => 'Can edit: sees everything, adds and edits items, deletes their own and adds expenses.';

  @override
  String get tripRolesAboutViewer => 'Read only: sees the whole trip and can export the report, but changes nothing.';

  @override
  String get budgetRevisionInfoAlone => 'The change only concerns you: it takes effect when you approve it.';

  @override
  String get bucketStepWhere => 'Where is it?';

  @override
  String get bucketStepWhat => 'What is it?';

  @override
  String get pageNotFoundTitle => 'This page does not exist';

  @override
  String get pageNotFoundBody => 'The address is wrong or the page has moved. Go back to your trips from here.';

  @override
  String get tripDriveFolderSubtitle => 'Where the trip files go';

  @override
  String get tripDriveFolderNone => 'No folder chosen';

  @override
  String get tripDriveFolderOk => 'Linked and checked';

  @override
  String get tripDriveFolderChecking => 'Checking…';

  @override
  String get tripDriveFolderUnchecked => 'Linked, not checked yet';

  @override
  String get tripDriveFolderNeedsPermission => 'Google asks for permission again: tap \"Reconnect Google Drive\" and sign in with the account of the folder.';

  @override
  String get tripDriveFolderNoAccess => 'This Google account can’t open the folder';

  @override
  String get tripDriveFolderNotFound => 'Folder deleted or not found';

  @override
  String get tripDriveFolderNoSpace => 'Google Drive storage is full';

  @override
  String get tripDriveFolderOffline => 'Not checked: no connection';

  @override
  String get tripDriveFolderError => 'The check failed';

  @override
  String get tripDriveFolderUnsupported => 'This folder is not on Google Drive: choose one on Google Drive.';

  @override
  String get tripDriveFolderOpen => 'Open the folder';

  @override
  String get tripDriveFolderReconnect => 'Reconnect Google Drive';

  @override
  String get tripDriveFolderChoose => 'Choose with Google Drive';

  @override
  String get tripDriveFolderCheck => 'Check';

  @override
  String get tripDriveFolderCheckHint => 'See whether the folder still opens';

  @override
  String get tripDriveFolderChange => 'Change folder';

  @override
  String get tripDriveFolderChangeHint => 'Pick another one with Google Drive';

  @override
  String get tripDriveFolderChecked => 'Folder checked: all good.';

  @override
  String get tripDriveFolderReconnected => 'Google Drive reconnected: the folder opens.';

  @override
  String get tripDriveFolderReconnectNoAccess => 'Google Drive is connected, but this account can’t open the trip folder.';

  @override
  String get tripDriveFolderChangeTitle => 'Change folder?';

  @override
  String get tripDriveFolderChangeBody => 'We link a new one. The files in the current folder stay where they are: we don’t move or delete them.';

  @override
  String get tripDriveFolderChanged => 'New folder linked.';

  @override
  String get tripDriveFolderYoursTitle => 'The folder stays yours';

  @override
  String get tripDriveFolderYoursBody => 'The app keeps only the link: the files stay in your Google Drive and we only see the folder you choose.';

  @override
  String get tripDriveFolderReadOnly => 'You can see the folder, but not change it.';

  @override
  String get tripInviteOldActive => 'An old invite link is still active.';

  @override
  String get tripInviteOldOff => 'Switch off the old link';

  @override
  String get tripInviteOldOffDone => 'Old link switched off.';

  @override
  String tripJoinAsks(String username) {
    return '@$username asks to join';
  }

  @override
  String get tripJoinRequestSent => 'Request sent. When the Organiser approves you, the trip appears among yours.';

  @override
  String driveUploadOnSave(String name) {
    return '$name · uploads when you save';
  }

  @override
  String get driveUploadRemove => 'Remove';

  @override
  String get driveSavingUpload => 'Uploading to Drive…';

  @override
  String get driveSaveUploadFailedTitle => 'The file did not reach Drive';

  @override
  String get driveSaveUploadFailedBody => 'You can try again, save the form without the file or go back to the form.';

  @override
  String get driveSaveWithoutFile => 'Save without the file';

  @override
  String get driveSaveBackToForm => 'Back to the form';

  @override
  String get driveSaveFailedTitle => 'The form was not saved';

  @override
  String get driveSaveFailedBody => 'The file is already in Drive: Try again saves with the same file. If you close the form, the file just uploaded goes to the Drive trash.';

  @override
  String get driveSaveClose => 'Close the form';

  @override
  String get driveRenameKept => 'Saved. The file on Drive keeps its old name.';

  @override
  String get itineraryTimeBad => 'Write the time like 21:30.';

  @override
  String get itineraryEndBeforeStart => 'The end is before the start.';

  @override
  String get itineraryEndWithoutStart => 'Write the start time too.';

  @override
  String get tripInformationOtherCity => 'Other city';

  @override
  String tripInformationRemoveCityTitle(Object city) {
    return 'Remove $city?';
  }

  @override
  String get tripInformationRemoveCityBody => 'The items of the trip in this city stay.';

  @override
  String get memoryLinkAlbum => 'Link an album';

  @override
  String get memoryPhotosEmpty => 'No albums yet. Tap \"Link an album\" and paste the link from Google Photos, iCloud or another site: only the link is saved here.';

  @override
  String get driveUseFolder => 'Use the Drive folder';

  @override
  String get driveUseFolderShareLine => 'Others can open it only if the folder is shared with them.';

  @override
  String get driveUseFolderTitle => 'Drive folder';

  @override
  String get driveUseFolderNoneOwner => 'This trip has no Drive folder yet.';

  @override
  String get driveUseFolderNoneOther => 'Ask the Organiser to link the Drive folder.';

  @override
  String get driveUseFolderConnect => 'Link the folder';

  @override
  String get driveUseFolderPopupClosed => 'The Google window was closed or the browser blocked it. If the browser blocks pop-ups, allow them for this site and try again.';

  @override
  String get driveUseFolderAdded => 'Folder link added.';

  @override
  String get driveUseFolderAlready => 'This folder is already among the links.';

  @override
  String get driveUseFolderFull => 'There is no room for another link.';

  @override
  String driveFolderLinkName(String name) {
    return 'Drive folder · $name';
  }

  @override
  String get driveFolderLinkPlain => 'Drive folder';

  @override
  String get memoryAlbumDefaultName => 'Trip photos';

  @override
  String get checklistDragHandle => 'Hold and drag to move';

  @override
  String get itineraryReorderFew => 'Reorder moves the items without a time: at least two are needed. Items with a time stay in time order.';

  @override
  String get tripInviteNotCopied => 'Link created, but not copied. Tap Copy again.';

  @override
  String get itineraryShareCopied => 'This browser cannot share: the day plan was copied, paste it where you like.';

  @override
  String get itineraryShareFailed => 'The plan could not be shared or copied.';

  @override
  String speseSplitPercentLeft(String percent) {
    return 'Left to reach 100%: $percent%';
  }

  @override
  String get speseSplitPercentDone => 'Total 100%: it adds up.';

  @override
  String speseSplitPercentOver(String percent) {
    return 'Over 100% by: $percent%';
  }

  @override
  String get budgetRevisionBadTotal => 'The total is not a valid amount.';

  @override
  String budgetRevisionBadAmount(String name) {
    return 'The amount for $name is not valid.';
  }

  @override
  String budgetRevisionOverTotal(String name, String total) {
    return 'The amount for $name is more than the total $total.';
  }

  @override
  String budgetRevisionSharesOff(String shares, String total) {
    return 'The shares add up to $shares, but the total is $total.';
  }

  @override
  String budgetRevisionPaidOver(String paid, String total) {
    return 'Who paid adds up to $paid, more than the total $total.';
  }

  @override
  String get budgetRevisionPlannedPaid => 'The status is “Planned”: nobody should have paid yet. Set who paid to 0 or change the status.';

  @override
  String budgetRevisionOutstandingFull(String total) {
    return 'The status is “Outstanding”: who paid must add up to less than $total.';
  }

  @override
  String budgetRevisionPaidShort(String paid, String total) {
    return 'The status is “Paid”: who paid adds up to $paid, but it must be $total.';
  }

  @override
  String tripDatesOutsideStays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stays',
      one: '1 stay',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideTransports(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transports',
      one: '1 transport',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideBookings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings',
      one: '1 booking',
    );
    return '$_temp0';
  }

  @override
  String get tripDatesShiftTitle => 'The return moves too';

  @override
  String tripDatesShiftBody(String date, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'The departure is after the old return: the return moves to $date, so the trip stays $_temp0 long.';
  }

  @override
  String get itineraryDayStillEmpty => 'Day still empty. Add with the +.';

  @override
  String sectionsSummaryNotesAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get noteAddTemplateHintV2 => 'Useful info, phrases, contacts';

  @override
  String get faqA5V2 => 'Only the organiser invites. In the trip open More > Travellers and tap \"Invite traveller\", then share the link. Whoever opens it asks to join: the organiser accepts the request in Travellers. You can turn the link off or make a new one.';

  @override
  String get faqA6V2 => 'It depends on the role. The organiser can do everything; \"Can edit\" adds and changes items; \"Read only\" only looks. You see the roles in More > Travellers > Roles and permissions. Only the organiser deletes the trip.';

  @override
  String get faqA7V2 => 'In More > Travellers tap your name, then \"Leave trip\". The organiser first passes the role to someone else, or deletes the trip.';

  @override
  String get faqA10V2 => 'In Expenses tap \"Accounts\": you see who owes whom. When a refund is done, also outside the app, whoever gave the money taps \"I paid\" and whoever got it taps \"I confirm\".';

  @override
  String get faqA14V2 => 'In Settings > Privacy and legal > Data export: you get one file with your profile and the data of your trips.';

  @override
  String get searchFilterSection => 'Section';

  @override
  String get searchFilterAll => 'All';

  @override
  String get tripHomeMemoriesHint => 'Read the diary again and open the trip albums.';

  @override
  String get tripHomeExportHint => 'The trip PDF, to keep or to share.';

  @override
  String get staysTypeToChoose => 'To choose';

  @override
  String get speseNotPaidYet => 'Not paid yet';

  @override
  String get b6MineTitle => 'My expenses';

  @override
  String b6AmountsIn(String symbol) {
    return 'Amounts in $symbol';
  }

  @override
  String get itineraryEditTitle => 'Edit item';

  @override
  String get itineraryBlockActualReal => 'How it really went';

  @override
  String get itineraryTimePick => 'Pick a time';

  @override
  String get itineraryEmptyStateNamed => 'You build the itinerary: add the items you want, one at a time, with \"Add item\" or from the section cards.';

  @override
  String get transportSharedExpense => 'One expense for the outbound and return';

  @override
  String get destinationPickerMapLabelK => 'World map';

  @override
  String get destinationPickerConfirmK => 'Confirm';

  @override
  String get tripSettingsPrivacyShortK => 'Access, invite link, Drive folder';

  @override
  String get tripPrivacyExternalArchiveK => 'Drive folder';

  @override
  String get tripPrivacyExternalArchiveNoneK => 'No Drive folder is linked to this trip.';

  @override
  String get itineraryMapDayNone => 'No places on this day';
}
