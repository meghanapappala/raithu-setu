import 'package:flutter_tts/flutter_tts.dart';
import 'app_language.dart';

class VoiceHelper {
  static final FlutterTts _tts = FlutterTts();

  static const Map<String, String> languageCodes = {
    "English": "en-US",
    "Telugu": "te-IN",
    "Hindi": "hi-IN",
    "Tamil": "ta-IN",
    "Kannada": "kn-IN",
    "Malayalam": "ml-IN",
    "Bengali": "bn-IN",
    "Marathi": "mr-IN",
    "Gujarati": "gu-IN",
    "Punjabi": "pa-IN",
  };

  static Future<void> speak(String text) async {
    final code = languageCodes[AppLanguage.current] ?? "en-US";

    await _tts.stop();
    await _tts.setLanguage(code);
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.speak(text);
  }

  static Future<void> stop() async {
    await _tts.stop();
  }
}
