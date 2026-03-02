import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_text.dart';
import '../services/otp_service.dart';
import '../services/biometric_service.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class FarmerRegistrationScreen extends StatefulWidget {
  const FarmerRegistrationScreen({super.key});

  @override
  State<FarmerRegistrationScreen> createState() =>
      _FarmerRegistrationScreenState();
}

class _FarmerRegistrationScreenState extends State<FarmerRegistrationScreen> {
  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final otpCtrl = TextEditingController();
  final villageCtrl = TextEditingController();
  final aadhaarCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  final FocusNode otpFocus = FocusNode(); // 🔥 FIX

  String verificationId = "";
  bool otpSent = false;
  bool otpVerified = false;
  bool biometricVerified = false;
  bool loading = false;

  static const Color darkGreen = Color(0xFF2E7D32);

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    otpCtrl.dispose();
    villageCtrl.dispose();
    aadhaarCtrl.dispose();
    passCtrl.dispose();
    confirmCtrl.dispose();
    otpFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // 🔥 IMPORTANT
      appBar: AppBar(
        backgroundColor: darkGreen,
        title: Text(AppText.get("farmer_reg")),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        keyboardDismissBehavior:
        ScrollViewKeyboardDismissBehavior.onDrag, // 🔥 FIX
        children: [
          _field(AppText.get("full_name"), nameCtrl),

          _field(
            AppText.get("phone"),
            phoneCtrl,
            keyboard: TextInputType.phone,
            inputFormatters: [LengthLimitingTextInputFormatter(10)],
          ),

          /// 🔐 SEND OTP
          if (!otpSent)
            _button(
              text: AppText.get("send_otp"),
              onTap: _sendOtp,
            ),

          /// 🔢 OTP VERIFY
          if (otpSent) ...[
            _field(
              AppText.get("enter_otp"),
              otpCtrl,
              keyboard: TextInputType.number,
              focusNode: otpFocus, // 🔥 FIX
              inputFormatters: [LengthLimitingTextInputFormatter(6)],
            ),
            _button(
              text: AppText.get("verify_otp"),
              onTap: _verifyOtp,
            ),
          ],

          _field(AppText.get("village"), villageCtrl),

          _field(
            AppText.get("aadhaar"),
            aadhaarCtrl,
            keyboard: TextInputType.number,
            obscure: true,
            inputFormatters: [LengthLimitingTextInputFormatter(12)],
          ),

          _field(
            AppText.get("create_password"),
            passCtrl,
            obscure: true,
          ),

          _field(
            AppText.get("confirm_password"),
            confirmCtrl,
            obscure: true,
          ),

          const SizedBox(height: 16),

          /// 🆔 BIOMETRIC
          GestureDetector(
            onTap: _verifyBiometric,
            child: Column(
              children: [
                Icon(
                  Icons.fingerprint,
                  size: 80,
                  color: biometricVerified ? Colors.green : Colors.grey,
                ),
                const SizedBox(height: 6),
                Text(AppText.get("fingerprint")),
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

  // ================= OTP =================

  Future<void> _sendOtp() async {
    if (phoneCtrl.text.length != 10) {
      _toast(AppText.get("invalid_phone"));
      return;
    }

    OTPService.sendOTP(
      phone: "+91${phoneCtrl.text}",
      onCodeSent: (id) {
        verificationId = id;
        otpSent = true;
        setState(() {});
        Future.delayed(const Duration(milliseconds: 300), () {
          otpFocus.requestFocus(); // 🔥 AUTO KEYBOARD
        });
        _toast(AppText.get("otp_sent"));
      },
      onError: (msg) => _toast(msg),
    );
  }

  Future<void> _verifyOtp() async {
    final bool result = await OTPService.verifyOTP(
      verificationId,
      otpCtrl.text,
    );

    otpVerified = result;
    _toast(
      result
          ? AppText.get("otp_verified")
          : AppText.get("otp_invalid"),
    );

    setState(() {});
  }

  // ================= BIOMETRIC =================

  Future<void> _verifyBiometric() async {
    final bool result = await BiometricService.authenticate();

    biometricVerified = result;

    _toast(
      result
          ? AppText.get("biometric_success")
          : AppText.get("biometric_failed"),
    );

    setState(() {});
  }

  // ================= REGISTER =================

  Future<void> _register() async {
    if (!otpVerified || !biometricVerified) {
      _toast(AppText.get("verify_pending"));
      return;
    }

    if (passCtrl.text != confirmCtrl.text) {
      _toast(AppText.get("password_mismatch"));
      return;
    }

    setState(() => loading = true);

    try {
      await ApiService.registerUser(
        role: "farmer",
        fullName: nameCtrl.text,
        phone: phoneCtrl.text,
        village: villageCtrl.text,
        aadhaar: aadhaarCtrl.text,
        password: passCtrl.text,
      );

      if (!mounted) return;

      _toast(AppText.get("register_success"));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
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
        FocusNode? focusNode,
        List<TextInputFormatter>? inputFormatters,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        obscureText: obscure,
        keyboardType: keyboard,
        inputFormatters: inputFormatters,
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
