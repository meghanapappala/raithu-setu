import 'package:flutter/material.dart';
import '../services/app_storage.dart';
import '../utils/app_language.dart';
import '../utils/voice_helper.dart';
import 'language_screen.dart';
import 'demo_video_screen.dart';
import 'role_selection_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _startFlow();
  }

  Future<void> _startFlow() async {
    await Future.delayed(const Duration(seconds: 3));
    await AppStorage.clearLanguage();
    await AppStorage.setDemoWatched(false);

    final String? lang = await AppStorage.getLanguage();
    final bool demoWatched = await AppStorage.isDemoWatched();

    if (!mounted) return;

    // 🟢 FIRST TIME → LANGUAGE SELECTION
    if (lang == null) {
      _go(const LanguageScreen());
      return;
    }

    // 🟢 RESTORE LANGUAGE
    AppLanguage.current = lang;

    // 🔊 Welcome voice ONLY after language exists
    VoiceHelper.speak(_welcomeText(lang));

    if (!demoWatched) {
      _go(DemoVideoScreen(selectedLanguage: lang));
    } else {
      _go(const RoleSelectionScreen());
    }
  }

  String _welcomeText(String lang) {
    switch (lang) {
      case "Telugu":
        return "రైతు సేతుకు స్వాగతం";
      case "Hindi":
        return "रैतु सेतु में आपका स्वागत है";
      case "Tamil":
        return "ரைத்து சேதுவிற்கு வரவேற்கிறோம்";
      case "Kannada":
        return "ರೈತು ಸೇತುವಿಗೆ ಸ್ವಾಗತ";
      case "Malayalam":
        return "റൈതു സേതുവിലേക്ക് സ്വാഗതം";
      case "Bengali":
        return "রাইথু সেতুতে স্বাগতম";
      case "Marathi":
        return "रैतु सेतूमध्ये आपले स्वागत आहे";
      case "Gujarati":
        return "રૈતુ સેતુમાં આપનું સ્વાગત છે";
      case "Punjabi":
        return "ਰੈਥੂ ਸੇਤੂ ਵਿੱਚ ਤੁਹਾਡਾ ਸਵਾਗਤ ਹੈ";
      default:
        return "Welcome to Raithu Setu";
    }
  }

  void _go(Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/logo.jpeg', width: 140),
                const SizedBox(height: 20),
                const Text(
                  "Raithu Setu",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "From Farmer to Buyer – Fair Price, No Middleman",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
