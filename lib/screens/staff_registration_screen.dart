import 'package:flutter/material.dart';
import '../utils/app_text.dart';
import '../services/api_service.dart';
import '../services/biometric_service.dart';
import 'login_screen.dart';

class StaffRegistrationScreen extends StatefulWidget {
  const StaffRegistrationScreen({super.key});

  @override
  State<StaffRegistrationScreen> createState() =>
      _StaffRegistrationScreenState();
}

class _StaffRegistrationScreenState extends State<StaffRegistrationScreen> {
  final nameCtrl = TextEditingController();
  final staffIdCtrl = TextEditingController();
  final officeCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  bool biometricVerified = false;
  bool loading = false;

  static const Color darkGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkGreen,
        title: Text(AppText.get("staff_reg")),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _field(AppText.get("full_name"), nameCtrl),

          _field(AppText.get("staff_id"), staffIdCtrl),

          _field(AppText.get("office_location"), officeCtrl),

          _field(
            AppText.get("phone"),
            phoneCtrl,
            keyboard: TextInputType.phone,
          ),

          _field(
            AppText.get("create_password"),
            passCtrl,
            obscure: true,
          ),

          const SizedBox(height: 16),

          /// 🆔 BIOMETRIC (ICON TAP UX)
          GestureDetector(
            onTap: _verifyBiometric,
            child: Column(
              children: [
                Icon(
                  Icons.fingerprint,
                  size: 80,
                  color:
                  biometricVerified ? Colors.green : Colors.grey,
                ),
                const SizedBox(height: 6),
                Text(
                  AppText.get("fingerprint"),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// ✅ REGISTER
          _button(
            text: loading
                ? AppText.get("registering")
                : AppText.get("register"),
            onTap: loading ? null : _register,
          ),
        ],
      ),
    );
  }

  // ================= BIOMETRIC =================

  Future<void> _verifyBiometric() async {
    biometricVerified =
    await BiometricService.authenticate();

    _toast(
      biometricVerified
          ? AppText.get("biometric_success")
          : AppText.get("biometric_failed"),
    );

    setState(() {});
  }

  // ================= REGISTER =================

  Future<void> _register() async {
    if (!biometricVerified) {
      _toast(AppText.get("verify_pending"));
      return;
    }

    setState(() => loading = true);

    try {
      await ApiService.registerUser(
        role: "staff",
        fullName: nameCtrl.text,
        phone: phoneCtrl.text,
        staffId: staffIdCtrl.text,
        officeLocation: officeCtrl.text,
        password: passCtrl.text,
      );

      if (!mounted) return;

      _toast(AppText.get("staff_register_success"));

      /// ✅ GO TO LOGIN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    } finally {
      setState(() => loading = false);
    }
  }

  // ================= UI HELPERS =================

  Widget _field(
      String label,
      TextEditingController controller, {
        bool obscure = false,
        TextInputType keyboard = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _button({required String text, VoidCallback? onTap}) {
    return SizedBox(
      height: 48,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }
}
