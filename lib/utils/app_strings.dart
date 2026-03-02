import 'app_language.dart';

class AppStrings {
  static String get homeTitle {
    switch (AppLanguage.current) {
      case "Telugu":
        return "హోమ్ స్క్రీన్";
      case "Hindi":
        return "होम स्क्रीन";
      case "Tamil":
        return "முகப்பு திரை";
      default:
        return "Home Screen";
    }
  }

  static String get welcome {
    switch (AppLanguage.current) {
      case "Telugu":
        return "స్వాగతం";
      case "Hindi":
        return "स्वागत है";
      case "Tamil":
        return "வரவேற்கிறோம்";
      default:
        return "Welcome";
    }
  }
}
