import 'app_language.dart';

class AppText {
  static String get(String key) {
    return _values[key]?[AppLanguage.current] ??
        _values[key]?["English"] ??
        key;
  }

  static const Map<String, Map<String, String>> _values = {

    // ================= ROLE =================

    "who_are_you": {
      "English": "Who are you?",
      "Telugu": "మీరు ఎవరు?",
      "Hindi": "आप कौन हैं?",
      "Tamil": "நீங்கள் யார்?",
      "Kannada": "ನೀವು ಯಾರು?",
      "Malayalam": "നിങ്ങൾ ആര്?",
      "Bengali": "আপনি কে?",
      "Marathi": "तुम्ही कोण?",
      "Gujarati": "તમે કોણ?",
      "Punjabi": "ਤੁਸੀਂ ਕੌਣ ਹੋ?",
    },

    "farmer": {
      "English": "Farmer",
      "Telugu": "రైతు",
      "Hindi": "किसान",
      "Tamil": "விவசாயி",
      "Kannada": "ರೈತ",
      "Malayalam": "കർഷകൻ",
      "Bengali": "কৃষক",
      "Marathi": "शेतकरी",
      "Gujarati": "ખેડૂત",
      "Punjabi": "ਕਿਸਾਨ",
    },

    "staff": {
      "English": "Sachivalayam Staff",
      "Telugu": "సచివాలయం సిబ్బంది",
      "Hindi": "सचिवालय स्टाफ",
      "Tamil": "சச்சிவாலயம் பணியாளர்",
      "Kannada": "ಸಚಿವಾಲಯ ಸಿಬ್ಬಂದಿ",
      "Malayalam": "സെക്രട്ടറിയറ്റ് സ്റ്റാഫ്",
      "Bengali": "সচিবালয় কর্মী",
      "Marathi": "सचिवालय कर्मचारी",
      "Gujarati": "સચિવાલય સ્ટాఫ",
      "Punjabi": "ਸਚਿਵਾਲਿਆ ਸਟਾਫ",
    },

    // ================= DASHBOARD =================

    "dashboard": {
      "English": "Dashboard",
      "Telugu": "డాష్‌బోర్డ్",
      "Hindi": "डैशबोर्ड",
    },

    "welcome": {
      "English": "Welcome",
      "Telugu": "స్వాగతం",
      "Hindi": "स्वागत है",
    },

    "mandi_prices": {
      "English": "Today's Mandi Prices",
      "Telugu": "ఈ రోజు మండీ ధరలు",
      "Hindi": "आज के मंडी भाव",
    },

    "add_crop": {
      "English": "Add Crop",
      "Telugu": "పంట జోడించండి",
      "Hindi": "फसल जोड़ें",
    },

    "my_crops": {
      "English": "My Crops",
      "Telugu": "నా పంటలు",
      "Hindi": "मेरी फसलें",
    },

    "buyer_offers": {
      "English": "Buyer Offers",
      "Telugu": "కొనుగోలుదారుల ఆఫర్లు",
      "Hindi": "खरीदार ऑफ़र",
    },

    "help_support": {
      "English": "Help / Support",
      "Telugu": "సహాయం",
      "Hindi": "सहायता",
    },

    // ================= BIOMETRIC =================

    "fingerprint": {
      "English": "Fingerprint Verification\nFor secure access",
      "Telugu": "వేలిముద్ర ధృవీకరణ\nభద్రత కోసం",
      "Hindi": "फिंगरप्रिंट सत्यापन\nसुरक्षा के लिए",
    },

    "scan_fingerprint": {
      "English": "Scan Fingerprint / Iris",
      "Telugu": "వేలిముద్ర / కంటి స్కాన్ చేయండి",
      "Hindi": "फिंगरप्रिंट / आईरिस स्कैन करें",
    },

    // ================= COMMON =================

    "register": {
      "English": "Register",
      "Telugu": "నమోదు చేయండి",
      "Hindi": "पंजीकरण करें",
    },

    "continue": {
      "English": "Continue",
      "Telugu": "కొనసాగించండి",
      "Hindi": "जारी रखें",
    },
    "login": {
      "English": "Login",
      "Telugu": "లాగిన్",
      "Hindi": "लॉगिन",
    },

    "otp_sent": {
      "English": "OTP Sent",
      "Telugu": "OTP పంపబడింది",
      "Hindi": "OTP भेजा गया",
    },

    "otp_invalid": {
      "English": "Invalid OTP",
      "Telugu": "తప్పు OTP",
      "Hindi": "गलत OTP",
    },

    "login_success": {
      "English": "Login Successful",
      "Telugu": "లాగిన్ విజయవంతం",
      "Hindi": "लॉगिन सफल",
    },

    "invalid_phone": {
      "English": "Invalid phone number",
      "Telugu": "తప్పు ఫోన్ నంబర్",
      "Hindi": "गलत फोन नंबर",
    },

    "sending": {
      "English": "Sending...",
      "Telugu": "పంపుతోంది...",
      "Hindi": "भेजा जा रहा है...",
    },

  };
}
