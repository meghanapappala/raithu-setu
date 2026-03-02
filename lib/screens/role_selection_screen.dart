import 'package:flutter/material.dart';
import '../utils/app_text.dart';
import 'farmer_registration_screen.dart';
import 'staff_registration_screen.dart';
import 'login_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: Text(AppText.get("who_are_you")),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            RoleCard(
              icon: Icons.agriculture,
              title: AppText.get("farmer"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const FarmerRegistrationScreen())),
            ),
            RoleCard(
              icon: Icons.account_balance,
              title: AppText.get("staff"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const StaffRegistrationScreen())),
            ),
            RoleCard(
              icon: Icons.shopping_cart,
              title: AppText.get("buyer"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

class RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const RoleCard({super.key, required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, size: 32, color: const Color(0xFF2E7D32)),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
