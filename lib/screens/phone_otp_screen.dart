import 'package:flutter/material.dart';
import 'biometric_screen.dart';

class PhoneOtpScreen extends StatefulWidget {
  final String role; // farmer / staff / buyer
  const PhoneOtpScreen({super.key, required this.role});

  @override
  State<PhoneOtpScreen> createState() => _PhoneOtpScreenState();
}

class _PhoneOtpScreenState extends State<PhoneOtpScreen> {
  bool otpSent = false;
  bool otpVerified = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Phone Verification")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            if (otpSent)
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter OTP",
                  border: OutlineInputBorder(),
                ),
              ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  otpSent = true;
                  otpVerified = true; // demo success
                });
              },
              child: Text(otpVerified ? "OTP Verified ✅" : "Send / Verify OTP"),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: otpVerified
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BiometricScreen(role: widget.role),
                  ),
                );
              }
                  : null,
              child: const Text("Continue"),
            ),
          ],
        ),
      ),
    );
  }
}
