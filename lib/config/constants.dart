class Constants {
  static const String passwordRegex =
      r'^(?=.*\d{1})(?=.*[A-Za-z\u0621-\u064A]{1})(?=.*[!@#$%^&*{|}?~_=+.\-]{0})(?=.*[a-zA-Z\u0621-\u064A0-9@$!%*?&{|}~_=+.\-])(?!.*\s).{6,100}$';

  static double bottomNavigationBarHeight = 56.0;

  // Order
  static String orderTypeDescending = "0";
  static String orderTypeAscending = "1";

  // Data Size Limit
  static String dataLimit = "10";

}
