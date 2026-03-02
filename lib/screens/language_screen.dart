import 'package:flutter/material.dart';
import '../services/app_storage.dart';
import '../utils/app_language.dart';
import '../utils/voice_helper.dart';
import 'demo_video_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = "English";

  final List<Map<String, String>> languages = [
    {"name": "English", "native": "English"},
    {"name": "Telugu", "native": "తెలుగు"},
    {"name": "Hindi", "native": "हिंदी"},
    {"name": "Tamil", "native": "தமிழ்"},
    {"name": "Kannada", "native": "ಕನ್ನಡ"},
    {"name": "Malayalam", "native": "മലയാളം"},
    {"name": "Bengali", "native": "বাংলা"},
    {"name": "Marathi", "native": "मराठी"},
    {"name": "Gujarati", "native": "ગુજરાતી"},
    {"name": "Punjabi", "native": "ਪੰਜਾਬੀ"},
  ];

  static const Color darkGreen = Color(0xFF2E7D32);
  static const Color midGreen = Color(0xFF66BB6A);
  static const Color lightGreen = Color(0xFFE8F5E9);
  static const Color mintGreen = Color(0xFFDFF3E6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [darkGreen, midGreen, lightGreen],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/images/logo.jpeg', width: 80),
              const SizedBox(height: 10),
              const Text(
                "Select Language",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: languages.length,
                  itemBuilder: (context, index) {
                    final lang = languages[index];
                    final isSelected = selectedLanguage == lang["name"];

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedLanguage = lang["name"]!;
                        });

                        AppLanguage.current = selectedLanguage;

                        VoiceHelper.speak(
                          "You selected $selectedLanguage",
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 6),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isSelected ? mintGreen : Colors.white,
                          border: Border.all(color: midGreen, width: 2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lang["native"]!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    lang["name"]!,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle,
                                color: darkGreen,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(20),
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () async {
                    await AppStorage.setLanguage(selectedLanguage);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DemoVideoScreen(
                          selectedLanguage: selectedLanguage,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
