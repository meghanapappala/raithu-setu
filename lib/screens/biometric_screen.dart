import 'package:flutter/material.dart';
import '../utils/app_text.dart';
import '../services/biometric_service.dart';
import 'farmer_registration_screen.dart';
import 'staff_registration_screen.dart';

class BiometricScreen extends StatefulWidget {
  final String role;
  const BiometricScreen({super.key, required this.role});

  @override
  State<BiometricScreen> createState() => _BiometricScreenState();
}

class _BiometricScreenState extends State<BiometricScreen> {
  bool verified = false;
  bool loading = false;

  static const Color darkGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkGreen,
        title: Text(AppText.get("fingerprint")),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// 🆔 FINGERPRINT ICON
            Icon(
              Icons.fingerprint,
              size: 110,
              color: verified ? darkGreen : Colors.grey,
            ),

            const SizedBox(height: 20),

            /// 📝 INFO TEXT
            Text(
              AppText.get("fingerprint"),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            /// 🔐 SCAN BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: loading ? null : _scanBiometric,
                child: Text(
                  verified
                      ? AppText.get("biometric_success")
                      : AppText.get("scan_fingerprint"),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// ➡ CONTINUE
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  verified ? darkGreen : Colors.grey.shade400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: verified ? _goNext : null,
                child: Text(AppText.get("continue")),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= BIOMETRIC =================

  Future<void> _scanBiometric() async {
    setState(() => loading = true);

    final result = await BiometricService.authenticate();

    if (!mounted) return;

    setState(() {
      verified = result;
      loading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result
              ? AppText.get("biometric_success")
              : AppText.get("biometric_failed"),
        ),
      ),
    );
  }

  // ================= NAVIGATION =================

  void _goNext() {
    if (widget.role == "farmer") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const FarmerRegistrationScreen(),
        ),
      );
    } else if (widget.role == "staff") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const StaffRegistrationScreen(),
        ),
      );
    }
  }
}
