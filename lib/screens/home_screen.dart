import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/app_language.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String lang = AppLanguage.current;

    return Scaffold(
      appBar: AppBar(
        title: Text(_getText(lang, "home_title")),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryGreen,
              Colors.white,
            ],
          ),
        ),
        // Empty body for now
        child: const Center(
          child: Text(
            "Screen content removed",
            style: TextStyle(color: Colors.black54, fontSize: 18),
          ),
        ),
      ),
    );
  }

  String _getText(String lang, String key) {
    const Map<String, Map<String, String>> texts = {
      "English": {"home_title": "Raithu Setu"},
      "Telugu": {"home_title": "రైతు సేతు"},
      "Hindi": {"home_title": "रायथु सेतु"},
      "Tamil": {"home_title": "ரைத்தூ சேது"},
      "Kannada": {"home_title": "ರೈತು ಸೇತು"},
      "Malayalam": {"home_title": "റൈതു സേതു"},
      "Bengali": {"home_title": "রাইথু সেতু"},
      "Marathi": {"home_title": "रायथू सेतू"},
      "Gujarati": {"home_title": "રાયથુ સેતુ"},
      "Punjabi": {"home_title": "ਰਾਇਥੂ ਸੇਤੂ"},
    };

    return texts[lang]?[key] ?? texts["English"]![key]!;
  }
}
