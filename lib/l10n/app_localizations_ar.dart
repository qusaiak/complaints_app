// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get language => 'اللغة';

  @override
  String get helloWorld => 'مرحبا عالم!';

  @override
  String hello(String username) {
    return ' مرحبا $username';
  }

  @override
  String get welcome => 'أهلا';

  @override
  String get empty_field_error_message => 'هذا الحقل مطلوب';

  @override
  String get invalid_mobile_number_error_message =>
      'الرجاء إدخال رقم وطني صحيح';

  @override
  String get invalid_national_number_error_message =>
      'Please enter a valid national number';

  @override
  String get password => 'كلمة المرور';

  @override
  String get forgot_password => 'نسيت كلمة المرور ؟';

  @override
  String get short_password_error_message =>
      'كلمة المرور يجب أن تكون 6 محارف على الأقل';

  @override
  String get password_with_regex_error_message =>
      'كلمة المرور يجب أن تحتوي حرف واحد ورقم واحد على الأقل';

  @override
  String get password_confirmation_error_message =>
      'تأكيد كلمة المرور لا يطابق كلمة المرور';

  @override
  String get no_results_found => 'لم يتم العثور على نتائج';

  @override
  String get no_results_found_subtitle => 'لم نتمكن من العثور على ما تبحث عنه';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get error_connection => 'يرجى التحقق من الإتصال بالإنترنت';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get later => 'لاحقاً';

  @override
  String get ok => 'تم';

  @override
  String get subscribe => 'اشترك';

  @override
  String get skip => 'تخطي';

  @override
  String get email => 'البريد الإالكتروني';

  @override
  String get invalid_email_address_error_message =>
      'الرجاء إدخال بريد إلكتروني صحيح';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get first_name => 'الاسم الأول';

  @override
  String get last_name => 'الاسم الأخير';

  @override
  String get did_not_receive_code => 'لم يصلك الرمز ؟';

  @override
  String get resend_code => 'إعادة إرسال الرمز';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get already_a_user => 'لديك حساب ؟';

  @override
  String get verify_account => 'تأكيد الحساب';

  @override
  String get confirm_password => 'تأكيد كلمة المرور';

  @override
  String get reset_password => 'إعادة تعيين كلمة المرور';

  @override
  String get old_password => 'كلمة المرور القديمة ';

  @override
  String get new_password => 'كلمة المرور الجديدة';

  @override
  String get do_not_have_an_account => 'ليس لديك حساب ؟';

  @override
  String get help_text_1 =>
      'ابقَ مسيطراً على صيدليتك مع أدوات ذكية لإدارة الأدوية والطلبات والمخزون.';

  @override
  String get help_text_2 =>
      'احصل على تحديثات فورية للمبيعات والأسعار لتنمية عملك بشكل أسرع.';

  @override
  String get help_text_3 =>
      'قم بأتمتة المهام اليومية لتتفرغ لما هو أهم — مرضاك.';

  @override
  String get btn_continue => 'استمرار';

  @override
  String get home => 'الرئيسية';

  @override
  String get orders => 'الطلبات';

  @override
  String get sales => 'المبيعات';

  @override
  String get stock => 'المخزون';

  @override
  String get logging_in => 'جاري تسجيل الدخول';

  @override
  String get app_title => 'تطبيق الشكاوى';

  @override
  String get creating_account => 'جاري إنشاء الحساب';

  @override
  String get card_id => 'الرقم الوطني';

  @override
  String get birthday => 'تاريخ الميلاد';

  @override
  String get successful_login_message => 'تم تسجيل الدخول بنجاح';

  @override
  String get successful_registration_message => 'تم إنشاء الحساب بنجاح';
}
