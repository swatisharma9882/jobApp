// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Nas`
  String get appName {
    return Intl.message(
      'Nas',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `Splash Screen`
  String get splashScreen {
    return Intl.message(
      'Splash Screen',
      name: 'splashScreen',
      desc: '',
      args: [],
    );
  }

  /// `Main Screen`
  String get mainScreen {
    return Intl.message(
      'Main Screen',
      name: 'mainScreen',
      desc: '',
      args: [],
    );
  }

  /// `Sign-up`
  String get signup {
    return Intl.message(
      'Sign-up',
      name: 'signup',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Email address`
  String get emailAddress {
    return Intl.message(
      'Email address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get enterYourEmail {
    return Intl.message(
      'Enter your email',
      name: 'enterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get enterYourPassword {
    return Intl.message(
      'Enter your password',
      name: 'enterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password Required`
  String get passwordRequired {
    return Intl.message(
      'Password Required',
      name: 'passwordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `or use one of your social profiles`
  String get orUseOneOfYourSocialProfiles {
    return Intl.message(
      'or use one of your social profiles',
      name: 'orUseOneOfYourSocialProfiles',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Google`
  String get signInWithGoogle {
    return Intl.message(
      'Sign in with Google',
      name: 'signInWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Facebook`
  String get signInWithFacebookTitle {
    return Intl.message(
      'Sign in with Facebook',
      name: 'signInWithFacebookTitle',
      desc: '',
      args: [],
    );
  }

  /// `Write something about yourself`
  String get writeSomethingAboutYourself {
    return Intl.message(
      'Write something about yourself',
      name: 'writeSomethingAboutYourself',
      desc: '',
      args: [],
    );
  }

  /// `Upload Photo`
  String get uploadPhoto {
    return Intl.message(
      'Upload Photo',
      name: 'uploadPhoto',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message(
      'Error',
      name: 'error',
      desc: '',
      args: [],
    );
  }

  /// `People around you need your\n assistance\nstart helping and get rewarded`
  String get peopleAroundYouNeedYournAssistancenstartHelpingAndGetRewarded {
    return Intl.message(
      'People around you need your\n assistance\nstart helping and get rewarded',
      name: 'peopleAroundYouNeedYournAssistancenstartHelpingAndGetRewarded',
      desc: '',
      args: [],
    );
  }

  /// `NEED Cash?`
  String get needCash {
    return Intl.message(
      'NEED Cash?',
      name: 'needCash',
      desc: '',
      args: [],
    );
  }

  /// `SLIDE`
  String get slide {
    return Intl.message(
      'SLIDE',
      name: 'slide',
      desc: '',
      args: [],
    );
  }

  /// `UP`
  String get up {
    return Intl.message(
      'UP',
      name: 'up',
      desc: '',
      args: [],
    );
  }

  /// `NEED Assistant?`
  String get needAssistant {
    return Intl.message(
      'NEED Assistant?',
      name: 'needAssistant',
      desc: '',
      args: [],
    );
  }

  /// `DOWN`
  String get down {
    return Intl.message(
      'DOWN',
      name: 'down',
      desc: '',
      args: [],
    );
  }

  /// `What are you up to today?`
  String get whatAreYouUpToToday {
    return Intl.message(
      'What are you up to today?',
      name: 'whatAreYouUpToToday',
      desc: '',
      args: [],
    );
  }

  /// `Hello`
  String get hello {
    return Intl.message(
      'Hello',
      name: 'hello',
      desc: '',
      args: [],
    );
  }

  /// `No worries many people near you\nare glad to help you\nDon't forget to reward them!`
  String get noWorriesManyPeopleNearYounareGladToHelpYoundont {
    return Intl.message(
      'No worries many people near you\nare glad to help you\nDon\'t forget to reward them!',
      name: 'noWorriesManyPeopleNearYounareGladToHelpYoundont',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message(
      'Name',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `Enter your name`
  String get enterYourFirstName {
    return Intl.message(
      'Enter your name',
      name: 'enterYourFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Last Name`
  String get lastName {
    return Intl.message(
      'Last Name',
      name: 'lastName',
      desc: '',
      args: [],
    );
  }

  /// `Enter your last name`
  String get enterYourLastName {
    return Intl.message(
      'Enter your last name',
      name: 'enterYourLastName',
      desc: '',
      args: [],
    );
  }

  /// `Choose your country`
  String get chooseYourCountry {
    return Intl.message(
      'Choose your country',
      name: 'chooseYourCountry',
      desc: '',
      args: [],
    );
  }

  /// `Upload ID`
  String get uploadId {
    return Intl.message(
      'Upload ID',
      name: 'uploadId',
      desc: '',
      args: [],
    );
  }

  /// `Upload your ID`
  String get uploadYourId {
    return Intl.message(
      'Upload your ID',
      name: 'uploadYourId',
      desc: '',
      args: [],
    );
  }

  /// `Upload your photo`
  String get uploadYourPhoto {
    return Intl.message(
      'Upload your photo',
      name: 'uploadYourPhoto',
      desc: '',
      args: [],
    );
  }

  /// `Type here...`
  String get typeHere {
    return Intl.message(
      'Type here...',
      name: 'typeHere',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, I accept the`
  String get byContinuingIAcceptThe {
    return Intl.message(
      'By continuing, I accept the',
      name: 'byContinuingIAcceptThe',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions & Privacy Policy.`
  String get termsAndConditionsPrivacyPolicy {
    return Intl.message(
      'Terms and Conditions & Privacy Policy.',
      name: 'termsAndConditionsPrivacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continue_button {
    return Intl.message(
      'Continue',
      name: 'continue_button',
      desc: '',
      args: [],
    );
  }

  /// `Resend available in {value}`
  String resendAvailableIn(Object value) {
    return Intl.message(
      'Resend available in $value',
      name: 'resendAvailableIn',
      desc: '',
      args: [value],
    );
  }

  /// `Send a New Code`
  String get sendANewCode {
    return Intl.message(
      'Send a New Code',
      name: 'sendANewCode',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message(
      'Verify',
      name: 'verify',
      desc: '',
      args: [],
    );
  }

  /// `Verification Code`
  String get verificationCode {
    return Intl.message(
      'Verification Code',
      name: 'verificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter 6-digit code`
  String get enter6digitCode {
    return Intl.message(
      'Enter 6-digit code',
      name: 'enter6digitCode',
      desc: '',
      args: [],
    );
  }

  /// `Verification`
  String get verification {
    return Intl.message(
      'Verification',
      name: 'verification',
      desc: '',
      args: [],
    );
  }

  /// `Enter the 6-digit code we sent to\n`
  String get enterThe6digitCodeWeSentTon {
    return Intl.message(
      'Enter the 6-digit code we sent to\n',
      name: 'enterThe6digitCodeWeSentTon',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter new password`
  String get pleaseEnterNewPassword {
    return Intl.message(
      'Please enter new password',
      name: 'pleaseEnterNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Re-Enter Password`
  String get reenterPassword {
    return Intl.message(
      'Re-Enter Password',
      name: 'reenterPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get pleaseConfirmYourPassword {
    return Intl.message(
      'Please confirm your password',
      name: 'pleaseConfirmYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Set Password`
  String get setPassword {
    return Intl.message(
      'Set Password',
      name: 'setPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter the email address to send code`
  String get enterTheEmailAddressToSendCode {
    return Intl.message(
      'Enter the email address to send code',
      name: 'enterTheEmailAddressToSendCode',
      desc: '',
      args: [],
    );
  }

  /// `Send Code`
  String get sendCode {
    return Intl.message(
      'Send Code',
      name: 'sendCode',
      desc: '',
      args: [],
    );
  }

  /// `No worries {value}`
  String noWorries(Object value) {
    return Intl.message(
      'No worries $value',
      name: 'noWorries',
      desc: '',
      args: [value],
    );
  }

  /// `Let’s get you a \nLifestyle Assistant :)`
  String get letsGetYouANlifestyleAssistant {
    return Intl.message(
      'Let’s get you a \nLifestyle Assistant :)',
      name: 'letsGetYouANlifestyleAssistant',
      desc: '',
      args: [],
    );
  }

  /// `Review & Rating`
  String get reviewRating {
    return Intl.message(
      'Review & Rating',
      name: 'reviewRating',
      desc: '',
      args: [],
    );
  }

  /// `Activity`
  String get activity {
    return Intl.message(
      'Activity',
      name: 'activity',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logOut {
    return Intl.message(
      'Log Out',
      name: 'logOut',
      desc: '',
      args: [],
    );
  }

  /// `Delete My Account`
  String get deleteMyAccount {
    return Intl.message(
      'Delete My Account',
      name: 'deleteMyAccount',
      desc: '',
      args: [],
    );
  }

  /// `My Profile`
  String get myProfile {
    return Intl.message(
      'My Profile',
      name: 'myProfile',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Messages`
  String get messages {
    return Intl.message(
      'Messages',
      name: 'messages',
      desc: '',
      args: [],
    );
  }

  /// `Activities`
  String get activities {
    return Intl.message(
      'Activities',
      name: 'activities',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Email Id`
  String get emailId {
    return Intl.message(
      'Email Id',
      name: 'emailId',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobileNumber {
    return Intl.message(
      'Mobile Number',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get age {
    return Intl.message(
      'Age',
      name: 'age',
      desc: '',
      args: [],
    );
  }

  /// `Contact info`
  String get contactInfo {
    return Intl.message(
      'Contact info',
      name: 'contactInfo',
      desc: '',
      args: [],
    );
  }

  /// `Bio`
  String get bio {
    return Intl.message(
      'Bio',
      name: 'bio',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Change Language`
  String get changeLanguage {
    return Intl.message(
      'Change Language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Take photo from Camera`
  String get takePhotoFromCamera {
    return Intl.message(
      'Take photo from Camera',
      name: 'takePhotoFromCamera',
      desc: '',
      args: [],
    );
  }

  /// `Choose Image`
  String get chooseImage {
    return Intl.message(
      'Choose Image',
      name: 'chooseImage',
      desc: '',
      args: [],
    );
  }

  /// `Select image from Gallery`
  String get selectImageFromGallery {
    return Intl.message(
      'Select image from Gallery',
      name: 'selectImageFromGallery',
      desc: '',
      args: [],
    );
  }

  /// `Choose ID Image`
  String get pickIdImage {
    return Intl.message(
      'Choose ID Image',
      name: 'pickIdImage',
      desc: '',
      args: [],
    );
  }

  /// `Choose Profile Picture`
  String get pickThePhoto {
    return Intl.message(
      'Choose Profile Picture',
      name: 'pickThePhoto',
      desc: '',
      args: [],
    );
  }

  /// `User info`
  String get userInfo {
    return Intl.message(
      'User info',
      name: 'userInfo',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Go to assistants review page`
  String get goToAssistantsReviewPage {
    return Intl.message(
      'Go to assistants review page',
      name: 'goToAssistantsReviewPage',
      desc: '',
      args: [],
    );
  }

  /// `Success!`
  String get success {
    return Intl.message(
      'Success!',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `Your request is posted`
  String get yourRequestIsPosted {
    return Intl.message(
      'Your request is posted',
      name: 'yourRequestIsPosted',
      desc: '',
      args: [],
    );
  }

  /// `Please wait for notifications\n\nYou can exit the app and\ncontinue using your phone as\nusual or you can go to the\nlifestyle assistants review page`
  String get pleaseWaitForNotifications {
    return Intl.message(
      'Please wait for notifications\n\nYou can exit the app and\ncontinue using your phone as\nusual or you can go to the\nlifestyle assistants review page',
      name: 'pleaseWaitForNotifications',
      desc: '',
      args: [],
    );
  }

  /// `How much are you willing to reward your lifestyle assistant?`
  String get howMuchAreYouWillingToRewardYourLifestyleAssistant {
    return Intl.message(
      'How much are you willing to reward your lifestyle assistant?',
      name: 'howMuchAreYouWillingToRewardYourLifestyleAssistant',
      desc: '',
      args: [],
    );
  }

  /// `Tell us what you need help with?`
  String get tellUsWhatYouNeedHelpWith {
    return Intl.message(
      'Tell us what you need help with?',
      name: 'tellUsWhatYouNeedHelpWith',
      desc: '',
      args: [],
    );
  }

  /// `Enter your job title`
  String get enterYourJobTitle {
    return Intl.message(
      'Enter your job title',
      name: 'enterYourJobTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tell us a bit more about your request so your Lifestyle Assistant knows exactly how to help and be prepared.`
  String get tellUsABitMoreAboutYourRequestSoYour {
    return Intl.message(
      'Tell us a bit more about your request so your Lifestyle Assistant knows exactly how to help and be prepared.',
      name: 'tellUsABitMoreAboutYourRequestSoYour',
      desc: '',
      args: [],
    );
  }

  /// `Set Location`
  String get setLocation {
    return Intl.message(
      'Set Location',
      name: 'setLocation',
      desc: '',
      args: [],
    );
  }

  /// `Add Pictures (Optional)`
  String get addPicturesOptional {
    return Intl.message(
      'Add Pictures (Optional)',
      name: 'addPicturesOptional',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong: {e}`
  String somethingWentWrong(Object e) {
    return Intl.message(
      'Something went wrong: $e',
      name: 'somethingWentWrong',
      desc: '',
      args: [e],
    );
  }

  /// `Date of birth`
  String get dateOfBirth {
    return Intl.message(
      'Date of birth',
      name: 'dateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message(
      'OK',
      name: 'ok',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `No Internet Connection`
  String get noInternetConnection {
    return Intl.message(
      'No Internet Connection',
      name: 'noInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection.`
  String get pleaseCheckYourInternetConnection {
    return Intl.message(
      'Please check your internet connection.',
      name: 'pleaseCheckYourInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Internet is required to proceed further.`
  String get internetIsRequiredToProceedFurther {
    return Intl.message(
      'Internet is required to proceed further.',
      name: 'internetIsRequiredToProceedFurther',
      desc: '',
      args: [],
    );
  }

  /// `Notification`
  String get notification {
    return Intl.message(
      'Notification',
      name: 'notification',
      desc: '',
      args: [],
    );
  }

  /// `View Profile`
  String get viewProfile {
    return Intl.message(
      'View Profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `Select Assistant`
  String get selectAssistant {
    return Intl.message(
      'Select Assistant',
      name: 'selectAssistant',
      desc: '',
      args: [],
    );
  }

  /// `Sort By`
  String get sortBy {
    return Intl.message(
      'Sort By',
      name: 'sortBy',
      desc: '',
      args: [],
    );
  }

  /// `by {value}`
  String bywithvalue(Object value) {
    return Intl.message(
      'by $value',
      name: 'bywithvalue',
      desc: '',
      args: [value],
    );
  }

  /// `Take it`
  String get takeIt {
    return Intl.message(
      'Take it',
      name: 'takeIt',
      desc: '',
      args: [],
    );
  }

  /// `Send counter offer`
  String get sendCounterOffer {
    return Intl.message(
      'Send counter offer',
      name: 'sendCounterOffer',
      desc: '',
      args: [],
    );
  }

  /// `Good Morning`
  String get goodMorning {
    return Intl.message(
      'Good Morning',
      name: 'goodMorning',
      desc: '',
      args: [],
    );
  }

  /// `Good Afternoon`
  String get goodAfternoon {
    return Intl.message(
      'Good Afternoon',
      name: 'goodAfternoon',
      desc: '',
      args: [],
    );
  }

  /// `Good Evening`
  String get goodEvening {
    return Intl.message(
      'Good Evening',
      name: 'goodEvening',
      desc: '',
      args: [],
    );
  }

  /// `Pick a location`
  String get selectALocationOnTheMap {
    return Intl.message(
      'Pick a location',
      name: 'selectALocationOnTheMap',
      desc: '',
      args: [],
    );
  }

  /// `Your Preferred Language`
  String get yourPreferredLanguage {
    return Intl.message(
      'Your Preferred Language',
      name: 'yourPreferredLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Get ready for your next job!`
  String get getReadyForYourNextJob {
    return Intl.message(
      'Get ready for your next job!',
      name: 'getReadyForYourNextJob',
      desc: '',
      args: [],
    );
  }

  /// `Tap a bubble, lend a hand, grab a reward :)`
  String get tapABubbleLendAHandGrabAReward {
    return Intl.message(
      'Tap a bubble, lend a hand, grab a reward :)',
      name: 'tapABubbleLendAHandGrabAReward',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get getStarted {
    return Intl.message(
      'Get Started',
      name: 'getStarted',
      desc: '',
      args: [],
    );
  }

  /// `Go to Jobs review page`
  String get goToJobsReviewPage {
    return Intl.message(
      'Go to Jobs review page',
      name: 'goToJobsReviewPage',
      desc: '',
      args: [],
    );
  }

  /// `Hang tight! The user is checking out your profile. We’ll ping you if you’re chosen. Exit the app or check out the Jobs Review page`
  String get hangTightTheUserIsCheckingOutYourProfileWell {
    return Intl.message(
      'Hang tight! The user is checking out your profile. We’ll ping you if you’re chosen. Exit the app or check out the Jobs Review page',
      name: 'hangTightTheUserIsCheckingOutYourProfileWell',
      desc: '',
      args: [],
    );
  }

  /// `Please wait...`
  String get pleaseWait {
    return Intl.message(
      'Please wait...',
      name: 'pleaseWait',
      desc: '',
      args: [],
    );
  }

  /// `Amount should not start with a space`
  String get amountShouldNotStartWithASpace {
    return Intl.message(
      'Amount should not start with a space',
      name: 'amountShouldNotStartWithASpace',
      desc: '',
      args: [],
    );
  }

  /// `Mobile number should not start with a space`
  String get mobileNumberShouldNotStartWithASpace {
    return Intl.message(
      'Mobile number should not start with a space',
      name: 'mobileNumberShouldNotStartWithASpace',
      desc: '',
      args: [],
    );
  }

  /// `Mobile number cannot exceed {value}`
  String mobileNumberCannotExceedMaxDigits(Object value) {
    return Intl.message(
      'Mobile number cannot exceed $value',
      name: 'mobileNumberCannotExceedMaxDigits',
      desc: '',
      args: [value],
    );
  }

  /// `Mobile number must be at least {value}`
  String mobileNumberMustBeAtLeastMinDigitsLong(Object value) {
    return Intl.message(
      'Mobile number must be at least $value',
      name: 'mobileNumberMustBeAtLeastMinDigitsLong',
      desc: '',
      args: [value],
    );
  }

  /// `Mobile number must contain digits only`
  String get mobileNumberMustContainDigitsOnly {
    return Intl.message(
      'Mobile number must contain digits only',
      name: 'mobileNumberMustContainDigitsOnly',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid numeric amount`
  String get pleaseEnterAValidNumericAmount {
    return Intl.message(
      'Please enter a valid numeric amount',
      name: 'pleaseEnterAValidNumericAmount',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get thisFieldIsRequired {
    return Intl.message(
      'This field is required',
      name: 'thisFieldIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `This field should not start with a space`
  String get thisFieldShouldNotStartWithASpace {
    return Intl.message(
      'This field should not start with a space',
      name: 'thisFieldShouldNotStartWithASpace',
      desc: '',
      args: [],
    );
  }

  /// `This field should not end with a space`
  String get thisFieldShouldNotEndWithASpace {
    return Intl.message(
      'This field should not end with a space',
      name: 'thisFieldShouldNotEndWithASpace',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logoutConfirmation {
    return Intl.message(
      'Logout',
      name: 'logoutConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to logout?`
  String get areYouSureYouWantToLogout {
    return Intl.message(
      'Are you sure you want to logout?',
      name: 'areYouSureYouWantToLogout',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Reviews & Ratings History`
  String get reviewsRatingsHistory {
    return Intl.message(
      'Reviews & Ratings History',
      name: 'reviewsRatingsHistory',
      desc: '',
      args: [],
    );
  }

  /// `Add Review`
  String get addReview {
    return Intl.message(
      'Add Review',
      name: 'addReview',
      desc: '',
      args: [],
    );
  }

  /// `image`
  String get image {
    return Intl.message(
      'image',
      name: 'image',
      desc: '',
      args: [],
    );
  }

  /// `For service`
  String get forService {
    return Intl.message(
      'For service',
      name: 'forService',
      desc: '',
      args: [],
    );
  }

  /// `service`
  String get service {
    return Intl.message(
      'service',
      name: 'service',
      desc: '',
      args: [],
    );
  }

  /// `description`
  String get description {
    return Intl.message(
      'description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `date`
  String get date {
    return Intl.message(
      'date',
      name: 'date',
      desc: '',
      args: [],
    );
  }

  /// `rating`
  String get rating {
    return Intl.message(
      'rating',
      name: 'rating',
      desc: '',
      args: [],
    );
  }

  /// `Please select a rating`
  String get pleaseSelectARating {
    return Intl.message(
      'Please select a rating',
      name: 'pleaseSelectARating',
      desc: '',
      args: [],
    );
  }

  /// `Review submitted successfully!`
  String get reviewSubmittedSuccessfully {
    return Intl.message(
      'Review submitted successfully!',
      name: 'reviewSubmittedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Error: $e`
  String get errorE {
    return Intl.message(
      'Error: \$e',
      name: 'errorE',
      desc: '',
      args: [],
    );
  }

  /// `ADD REVIEW & RATING`
  String get addReviewRating {
    return Intl.message(
      'ADD REVIEW & RATING',
      name: 'addReviewRating',
      desc: '',
      args: [],
    );
  }

  /// `Ratings`
  String get ratings {
    return Intl.message(
      'Ratings',
      name: 'ratings',
      desc: '',
      args: [],
    );
  }

  /// `Rate your experience`
  String get rateYourExperience {
    return Intl.message(
      'Rate your experience',
      name: 'rateYourExperience',
      desc: '',
      args: [],
    );
  }

  /// `Review`
  String get review {
    return Intl.message(
      'Review',
      name: 'review',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your review`
  String get pleaseEnterYourReview {
    return Intl.message(
      'Please enter your review',
      name: 'pleaseEnterYourReview',
      desc: '',
      args: [],
    );
  }

  /// `No Review available`
  String get noreviewsavailable {
    return Intl.message(
      'No Review available',
      name: 'noreviewsavailable',
      desc: '',
      args: [],
    );
  }

  /// `demo`
  String get demoText {
    return Intl.message(
      'demo',
      name: 'demoText',
      desc: '',
      args: [],
    );
  }

  /// `No data found`
  String get noDataFound {
    return Intl.message(
      'No data found',
      name: 'noDataFound',
      desc: '',
      args: [],
    );
  }

  /// `No Jobs for Review`
  String get nojobstoreview {
    return Intl.message(
      'No Jobs for Review',
      name: 'nojobstoreview',
      desc: '',
      args: [],
    );
  }

  /// `title`
  String get title {
    return Intl.message(
      'title',
      name: 'title',
      desc: '',
      args: [],
    );
  }

  /// `About {value}`
  String aboutAcceptedusersname(Object value) {
    return Intl.message(
      'About $value',
      name: 'aboutAcceptedusersname',
      desc: '',
      args: [value],
    );
  }

  /// `Other Information`
  String get otherInformation {
    return Intl.message(
      'Other Information',
      name: 'otherInformation',
      desc: '',
      args: [],
    );
  }

  /// `You are all set!`
  String get youAreAllSet {
    return Intl.message(
      'You are all set!',
      name: 'youAreAllSet',
      desc: '',
      args: [],
    );
  }

  /// `Your Lifestyle Assistant will\n call you in a bit`
  String get yourLifestyleAssistantWillnCallYouInABit {
    return Intl.message(
      'Your Lifestyle Assistant will\n call you in a bit',
      name: 'yourLifestyleAssistantWillnCallYouInABit',
      desc: '',
      args: [],
    );
  }

  /// `ASSIGNED TO`
  String get assignedTo {
    return Intl.message(
      'ASSIGNED TO',
      name: 'assignedTo',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message(
      'Close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `Recommended Assistants`
  String get recommendedAssistants {
    return Intl.message(
      'Recommended Assistants',
      name: 'recommendedAssistants',
      desc: '',
      args: [],
    );
  }

  /// `No Recommended assistants found`
  String get noRecommendedAssistantsFound {
    return Intl.message(
      'No Recommended assistants found',
      name: 'noRecommendedAssistantsFound',
      desc: '',
      args: [],
    );
  }

  /// `Past Assistance Provided`
  String get pastAssistanceProvided {
    return Intl.message(
      'Past Assistance Provided',
      name: 'pastAssistanceProvided',
      desc: '',
      args: [],
    );
  }

  /// `No past assistants found`
  String get noPastAssistantsFound {
    return Intl.message(
      'No past assistants found',
      name: 'noPastAssistantsFound',
      desc: '',
      args: [],
    );
  }

  /// `Active Assistants`
  String get activeAssistants {
    return Intl.message(
      'Active Assistants',
      name: 'activeAssistants',
      desc: '',
      args: [],
    );
  }

  /// `No active assistants found`
  String get noActiveAssistantsFound {
    return Intl.message(
      'No active assistants found',
      name: 'noActiveAssistantsFound',
      desc: '',
      args: [],
    );
  }

  /// `Go to assistant review page`
  String get goToAssistantReviewPage {
    return Intl.message(
      'Go to assistant review page',
      name: 'goToAssistantReviewPage',
      desc: '',
      args: [],
    );
  }

  /// `Past Assistants`
  String get pastAssistants {
    return Intl.message(
      'Past Assistants',
      name: 'pastAssistants',
      desc: '',
      args: [],
    );
  }

  /// `Mark Complete`
  String get markComplete {
    return Intl.message(
      'Mark Complete',
      name: 'markComplete',
      desc: '',
      args: [],
    );
  }

  /// `Chat with Admin`
  String get chatWithAdmin {
    return Intl.message(
      'Chat with Admin',
      name: 'chatWithAdmin',
      desc: '',
      args: [],
    );
  }

  /// `Select Activity`
  String get selectActivity {
    return Intl.message(
      'Select Activity',
      name: 'selectActivity',
      desc: '',
      args: [],
    );
  }

  /// `User Activity`
  String get userActivity {
    return Intl.message(
      'User Activity',
      name: 'userActivity',
      desc: '',
      args: [],
    );
  }

  /// `Hirer Activity`
  String get hirerActivity {
    return Intl.message(
      'Hirer Activity',
      name: 'hirerActivity',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get areYouSureYouWantToDeleteYourAccount {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'areYouSureYouWantToDeleteYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message(
      'Delete',
      name: 'delete',
      desc: '',
      args: [],
    );
  }

  /// `Location not found !!`
  String get locationNotFound {
    return Intl.message(
      'Location not found !!',
      name: 'locationNotFound',
      desc: '',
      args: [],
    );
  }

  /// `No human detected. Please retake the photo.`
  String get noHumanDetectedPleaseRetakeThePhoto {
    return Intl.message(
      'No human detected. Please retake the photo.',
      name: 'noHumanDetectedPleaseRetakeThePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Please accept Terms and Conditions`
  String get pleaseAcceptTermsAndConditions {
    return Intl.message(
      'Please accept Terms and Conditions',
      name: 'pleaseAcceptTermsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `Apply filter`
  String get applyFilter {
    return Intl.message(
      'Apply filter',
      name: 'applyFilter',
      desc: '',
      args: [],
    );
  }

  /// `Max Amount`
  String get maxAmount {
    return Intl.message(
      'Max Amount',
      name: 'maxAmount',
      desc: '',
      args: [],
    );
  }

  /// `Distance`
  String get distance {
    return Intl.message(
      'Distance',
      name: 'distance',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get reset {
    return Intl.message(
      'Reset',
      name: 'reset',
      desc: '',
      args: [],
    );
  }

  /// `Need help with`
  String get needHelpWith {
    return Intl.message(
      'Need help with',
      name: 'needHelpWith',
      desc: '',
      args: [],
    );
  }

  /// `In progress`
  String get inProgress {
    return Intl.message(
      'In progress',
      name: 'inProgress',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get pending {
    return Intl.message(
      'Pending',
      name: 'pending',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contactUs {
    return Intl.message(
      'Contact Us',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `Unable to get current location.`
  String get unableToGetCurrentLocation {
    return Intl.message(
      'Unable to get current location.',
      name: 'unableToGetCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Your message`
  String get yourMessage {
    return Intl.message(
      'Your message',
      name: 'yourMessage',
      desc: '',
      args: [],
    );
  }

  /// `assignedTo`
  String get assignedto {
    return Intl.message(
      'assignedTo',
      name: 'assignedto',
      desc: '',
      args: [],
    );
  }

  /// `typeHere`
  String get typehere {
    return Intl.message(
      'typeHere',
      name: 'typehere',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message(
      'Clear',
      name: 'clear',
      desc: '',
      args: [],
    );
  }

  /// `Signed out successfully`
  String get signedOutSuccessfully {
    return Intl.message(
      'Signed out successfully',
      name: 'signedOutSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Min Amount`
  String get minAmount {
    return Intl.message(
      'Min Amount',
      name: 'minAmount',
      desc: '',
      args: [],
    );
  }

  /// `Select Job`
  String get selectJob {
    return Intl.message(
      'Select Job',
      name: 'selectJob',
      desc: '',
      args: [],
    );
  }

  /// `Pick Your Birth date`
  String get pickYourBirthDate {
    return Intl.message(
      'Pick Your Birth date',
      name: 'pickYourBirthDate',
      desc: '',
      args: [],
    );
  }

  /// `Delete Chat`
  String get deleteChat {
    return Intl.message(
      'Delete Chat',
      name: 'deleteChat',
      desc: '',
      args: [],
    );
  }

  /// `Unblock User`
  String get unblockUser {
    return Intl.message(
      'Unblock User',
      name: 'unblockUser',
      desc: '',
      args: [],
    );
  }

  /// `Block User`
  String get blockUser {
    return Intl.message(
      'Block User',
      name: 'blockUser',
      desc: '',
      args: [],
    );
  }

  /// `You can't send messages to this chat because you’ve blocked this user.`
  String get youCantSendMessagesToThisChatBecauseYouveBlocked {
    return Intl.message(
      'You can\'t send messages to this chat because you’ve blocked this user.',
      name: 'youCantSendMessagesToThisChatBecauseYouveBlocked',
      desc: '',
      args: [],
    );
  }

  /// `Unblock`
  String get unblock {
    return Intl.message(
      'Unblock',
      name: 'unblock',
      desc: '',
      args: [],
    );
  }

  /// `Warning`
  String get warning {
    return Intl.message(
      'Warning',
      name: 'warning',
      desc: '',
      args: [],
    );
  }

  /// `You can't send messages because this user has blocked you.`
  String get youCantSendMessagesBecauseUserBlockedYou {
    return Intl.message(
      'You can\'t send messages because this user has blocked you.',
      name: 'youCantSendMessagesBecauseUserBlockedYou',
      desc: '',
      args: [],
    );
  }

  /// `No messages yet`
  String get noMessagesYet {
    return Intl.message(
      'No messages yet',
      name: 'noMessagesYet',
      desc: '',
      args: [],
    );
  }

  /// `Map View`
  String get mapView {
    return Intl.message(
      'Map View',
      name: 'mapView',
      desc: '',
      args: [],
    );
  }

  /// `Location permission required to continue.`
  String get locationPermissionRequiredToContinue {
    return Intl.message(
      'Location permission required to continue.',
      name: 'locationPermissionRequiredToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Location access is turned off. Tap ENABLE to turn it on.`
  String get locationAccessIsTurnedOffTapEnableToTurnIt {
    return Intl.message(
      'Location access is turned off. Tap ENABLE to turn it on.',
      name: 'locationAccessIsTurnedOffTapEnableToTurnIt',
      desc: '',
      args: [],
    );
  }

  /// `ENABLE`
  String get enable {
    return Intl.message(
      'ENABLE',
      name: 'enable',
      desc: '',
      args: [],
    );
  }

  /// `Location Permission`
  String get locationPermission {
    return Intl.message(
      'Location Permission',
      name: 'locationPermission',
      desc: '',
      args: [],
    );
  }

  /// `Job Assigned`
  String get jobAssigned {
    return Intl.message(
      'Job Assigned',
      name: 'jobAssigned',
      desc: '',
      args: [],
    );
  }

  /// `You have reached at the marked location`
  String get youHaveReachedAtTheMarkedLocation {
    return Intl.message(
      'You have reached at the marked location',
      name: 'youHaveReachedAtTheMarkedLocation',
      desc: '',
      args: [],
    );
  }

  /// `No Job Found`
  String get noJobFound {
    return Intl.message(
      'No Job Found',
      name: 'noJobFound',
      desc: '',
      args: [],
    );
  }

  /// `Show less`
  String get showLess {
    return Intl.message(
      'Show less',
      name: 'showLess',
      desc: '',
      args: [],
    );
  }

  /// `Read more`
  String get readMore {
    return Intl.message(
      'Read more',
      name: 'readMore',
      desc: '',
      args: [],
    );
  }

  /// `No Active Assistance`
  String get noActiveAssistance {
    return Intl.message(
      'No Active Assistance',
      name: 'noActiveAssistance',
      desc: '',
      args: [],
    );
  }

  /// `Delete Job`
  String get deleteJob {
    return Intl.message(
      'Delete Job',
      name: 'deleteJob',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to remove\n'{value}'?`
  String areYouSureYouWantToRemovenjobtitle(Object value) {
    return Intl.message(
      'Are you sure you want to remove\n\'$value\'?',
      name: 'areYouSureYouWantToRemovenjobtitle',
      desc: '',
      args: [value],
    );
  }

  /// `Notifications Preference`
  String get notificationsPreference {
    return Intl.message(
      'Notifications Preference',
      name: 'notificationsPreference',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `No notifications yet`
  String get noNotificationsYet {
    return Intl.message(
      'No notifications yet',
      name: 'noNotificationsYet',
      desc: '',
      args: [],
    );
  }

  /// `Show more`
  String get showMore {
    return Intl.message(
      'Show more',
      name: 'showMore',
      desc: '',
      args: [],
    );
  }

  /// `JD`
  String get jd {
    return Intl.message(
      'JD',
      name: 'jd',
      desc: '',
      args: [],
    );
  }

  /// `Similar Jobs Done`
  String get similarJobsDone {
    return Intl.message(
      'Similar Jobs Done',
      name: 'similarJobsDone',
      desc: '',
      args: [],
    );
  }

  /// `Total Jobs Accomplished`
  String get totalJobsAccomplished {
    return Intl.message(
      'Total Jobs Accomplished',
      name: 'totalJobsAccomplished',
      desc: '',
      args: [],
    );
  }

  /// `Congrats!`
  String get congrats {
    return Intl.message(
      'Congrats!',
      name: 'congrats',
      desc: '',
      args: [],
    );
  }

  /// `Job Completed`
  String get jobCompleted {
    return Intl.message(
      'Job Completed',
      name: 'jobCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Please accept Terms and Condition & Privacy Policy.`
  String get pleaseAcceptTermsAndConditionPrivacyPolicy {
    return Intl.message(
      'Please accept Terms and Condition & Privacy Policy.',
      name: 'pleaseAcceptTermsAndConditionPrivacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Please move closer to the camera`
  String get pleaseMoveCloserToTheCamera {
    return Intl.message(
      'Please move closer to the camera',
      name: 'pleaseMoveCloserToTheCamera',
      desc: '',
      args: [],
    );
  }

  /// `Make sure your full face is visible`
  String get makeSureYourFullFaceIsVisible {
    return Intl.message(
      'Make sure your full face is visible',
      name: 'makeSureYourFullFaceIsVisible',
      desc: '',
      args: [],
    );
  }

  /// `Open your eyes clearly`
  String get openYourEyesClearly {
    return Intl.message(
      'Open your eyes clearly',
      name: 'openYourEyesClearly',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email address`
  String get pleaseEnterYourEmailAddress {
    return Intl.message(
      'Please enter your email address',
      name: 'pleaseEnterYourEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Email cannot exceed {value} characters`
  String emailCannotExceed(Object value) {
    return Intl.message(
      'Email cannot exceed $value characters',
      name: 'emailCannotExceed',
      desc: '',
      args: [value],
    );
  }

  /// `Enter a valid email address (e.g. name@example.com)`
  String get enterAValidEmailAddressEgNameexamplecom {
    return Intl.message(
      'Enter a valid email address (e.g. name@example.com)',
      name: 'enterAValidEmailAddressEgNameexamplecom',
      desc: '',
      args: [],
    );
  }

  /// `Email should not start with a space`
  String get emailShouldNotStartWithASpace {
    return Intl.message(
      'Email should not start with a space',
      name: 'emailShouldNotStartWithASpace',
      desc: '',
      args: [],
    );
  }

  /// `Admin Notifications`
  String get adminNotifications {
    return Intl.message(
      'Admin Notifications',
      name: 'adminNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Offer Notifications`
  String get offerNotifications {
    return Intl.message(
      'Offer Notifications',
      name: 'offerNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw Job`
  String get withdrawJob {
    return Intl.message(
      'Withdraw Job',
      name: 'withdrawJob',
      desc: '',
      args: [],
    );
  }

  /// `Selected job not found in unreviewed list.`
  String get selectedJobNotFoundInUnreviewedList {
    return Intl.message(
      'Selected job not found in unreviewed list.',
      name: 'selectedJobNotFoundInUnreviewedList',
      desc: '',
      args: [],
    );
  }

  /// `Enable location to continue`
  String get enableLocationToContinue {
    return Intl.message(
      'Enable location to continue',
      name: 'enableLocationToContinue',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
