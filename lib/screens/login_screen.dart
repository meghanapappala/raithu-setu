import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:local_auth/local_auth.dart';

import '../utils/app_text.dart';
import 'farmer_dashboard.dart'; // later role-based routing cheyyachu

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController otpCtrl = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final LocalAuthentication _localAuth = LocalAuthentication();

  String verificationId = "";
  bool otpSent = false;
  bool loading = false;

  static const Color darkGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkGreen,
        title: Text(AppText.get("login")),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          /// 📱 PHONE NUMBER
          _field(
            AppText.get("phone"),
            phoneCtrl,
            keyboard: TextInputType.phone,
          ),

          const SizedBox(height: 12),

          /// 🔐 SEND OTP
          if (!otpSent)
            _button(
              text: loading
                  ? AppText.get("sending") ?? "Sending..."
                  : AppText.get("send_otp"),
              onTap: loading ? null : _sendOTP,
            ),

          /// 🔢 OTP + VERIFY
          if (otpSent) ...[
            const SizedBox(height: 12),
            _field(
              AppText.get("enter_otp"),
              otpCtrl,
              keyboard: TextInputType.number,
            ),
            const SizedBox(height: 10),
            _button(
              text: AppText.get("verify_otp"),
              onTap: _verifyOTP,
            ),
          ],

          const SizedBox(height: 30),

          /// 🆔 BIOMETRIC LOGIN
          ElevatedButton.icon(
            icon: const Icon(Icons.fingerprint, size: 28),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade800,
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            label: Text(
              AppText.get("scan_fingerprint"),
              textAlign: TextAlign.center,
            ),
            onPressed: _biometricLogin,
          ),
        ],
      ),
    );
  }

  // ================= OTP =================

  Future<void> _sendOTP() async {
    if (phoneCtrl.text.length != 10) {
      _toast(AppText.get("invalid_phone") ?? "Invalid phone number");
      return;
    }

    setState(() => loading = true);

    await _auth.verifyPhoneNumber(
      phoneNumber: "+91${phoneCtrl.text}",
      verificationCompleted: (cred) async {
        await _auth.signInWithCredential(cred);
        if (!mounted) return;
        _goDashboard();
      },
      verificationFailed: (e) {
        _toast(e.message ?? "OTP failed");
      },
      codeSent: (id, _) {
        setState(() {
          verificationId = id;
          otpSent = true;
        });
        _toast(AppText.get("otp_sent"));
      },
      codeAutoRetrievalTimeout: (_) {},
    );

    setState(() => loading = false);
  }

  Future<void> _verifyOTP() async {
    try {
      final cred = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otpCtrl.text,
      );

      await _auth.signInWithCredential(cred);

      if (!mounted) return;
      _toast(AppText.get("login_success"));
      _goDashboard();
    } catch (_) {
      _toast(AppText.get("otp_invalid"));
    }
  }

  // ================= BIOMETRIC =================

  Future<void> _biometricLogin() async {
    try {
      bool canCheck = await _localAuth.canCheckBiometrics;
      if (!canCheck) {
        _toast(AppText.get("biometric_failed"));
        return;
      }

      bool ok = await _localAuth.authenticate(
        localizedReason: AppText.get("fingerprint"),
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (ok && mounted) {
        _toast(AppText.get("login_success"));
        _goDashboard();
      }
    } catch (_) {
      _toast(AppText.get("biometric_failed"));
    }
  }

  // ================= NAVIGATION =================

  void _goDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const FarmerDashboard()),
    );
  }

  // ================= UI HELPERS =================

  Widget _field(
      String label,
      TextEditingController ctrl, {
        TextInputType keyboard = TextInputType.text,
      }) {
    return TextField(
      controller: ctrl,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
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
