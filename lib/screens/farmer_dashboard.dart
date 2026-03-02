import 'package:flutter/material.dart';
import '../utils/app_text.dart';

class FarmerDashboard extends StatelessWidget {
  const FarmerDashboard({super.key});

  static const Color darkGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkGreen,
        title: Text(AppText.get("dashboard")),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// 🌾 WELCOME
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              "${AppText.get("welcome")}, Ramesh Anna 🌾",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// 📊 MANDI PRICES (placeholder)
          _card(
            icon: Icons.trending_up,
            title: AppText.get("mandi_prices"),
            subtitle: "Paddy ₹2100 / Quintal",
          ),

          const SizedBox(height: 16),

          /// 🔘 ACTION BUTTONS
          _actionBtn(Icons.add_circle, AppText.get("add_crop")),
          _actionBtn(Icons.inventory, AppText.get("my_crops")),
          _actionBtn(Icons.handshake, AppText.get("buyer_offers")),
          _actionBtn(Icons.support_agent, AppText.get("help_support")),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: darkGreen,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () {},
      ),
    );
  }

  Widget _card({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: darkGreen),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
