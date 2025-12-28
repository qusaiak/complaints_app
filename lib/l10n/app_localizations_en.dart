// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'English';

  @override
  String get helloWorld => 'Hello World!';

  @override
  String hello(String username) {
    return 'Hi $username';
  }

  @override
  String get welcome => 'Welcome';

  @override
  String get empty_field_error_message => 'This field is required';

  @override
  String get invalid_mobile_number_error_message =>
      'Please enter a valid mobile number';

  @override
  String get invalid_national_number_error_message =>
      'Please enter a valid national number';

  @override
  String get password => 'Password';

  @override
  String get forgot_password => 'Forgot password ?';

  @override
  String get short_password_error_message =>
      'password must be at least 6 characters';

  @override
  String get password_with_regex_error_message =>
      'password must contain at least 1 letter and 1 number';

  @override
  String get password_confirmation_error_message =>
      'Confirm password does not match password';

  @override
  String get no_results_found => 'No Results Found';

  @override
  String get no_results_found_subtitle =>
      'We couldn\'t find what you\'re looking for';

  @override
  String get retry => 'Retry';

  @override
  String get error_connection => 'Please check your internet connection';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get cancel => 'Cancel';

  @override
  String get later => 'Later';

  @override
  String get ok => 'OK';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get skip => 'Skip';

  @override
  String get email => 'Email Address';

  @override
  String get invalid_email_address_error_message =>
      'Please enter a valid email address';

  @override
  String get register => 'Register';

  @override
  String get first_name => 'First Name';

  @override
  String get last_name => 'Last Name';

  @override
  String get did_not_receive_code => 'Didn\'t receive code ?';

  @override
  String get resend_code => 'Resend code';

  @override
  String get login => 'Login';

  @override
  String get already_a_user => 'Already a user ?';

  @override
  String get verify_account => 'Verify Account';

  @override
  String get confirm_password => 'Confirm Password';

  @override
  String get reset_password => 'Reset Password';

  @override
  String get old_password => 'Old Password';

  @override
  String get new_password => 'New Password';

  @override
  String get do_not_have_an_account => 'Don\'t have an account ?';

  @override
  String get help_text_1 =>
      'Stay in control of your pharmacy with smart tools to manage medicines, orders, and stock.';

  @override
  String get help_text_2 =>
      'Get real-time updates on sales and prices to grow your business faster.';

  @override
  String get help_text_3 =>
      'Automate daily tasks so you can focus on what matters most — your patients.';

  @override
  String get btn_continue => 'Continue';

  @override
  String get home => 'Home';

  @override
  String get orders => 'Orders';

  @override
  String get sales => 'Sales';

  @override
  String get stock => 'Stock';

  @override
  String get logging_in => 'Logging in';

  @override
  String get app_title => 'Complaints App';

  @override
  String get creating_account => 'Creating account';

  @override
  String get card_id => 'National Number';

  @override
  String get birthday => 'Birthday';

  @override
  String get successful_login_message => 'Login Successfully';

  @override
  String get successful_registration_message =>
      'Account Registered Successfully';
}
