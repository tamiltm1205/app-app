import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Wallet'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Wallet Balance Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: AppTheme.primaryTeal,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: AppTheme.primaryTeal.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Column(
                children: [
                  const Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('\$2,450.00', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _walletAction(Icons.add_circle_outline, 'Add Money'),
                      _walletAction(Icons.history, 'History'),
                      _walletAction(Icons.currency_exchange, 'Convert'),
                    ],
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            _sectionHeader('Recent Transactions'),
            const SizedBox(height: 16),
            _transactionItem('Kerala Homestay Payment', '-\$135.00', 'Dec 12, 2023', Colors.red),
            _transactionItem('Spice Market Walk', '-\$15.00', 'Dec 11, 2023', Colors.red),
            _transactionItem('Cashback Reward', '+\$5.00', 'Dec 10, 2023', Colors.green),
            
            const SizedBox(height: 32),
            _sectionHeader('Use wallet to pay'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _payCategory(Icons.hotel_outlined, 'Stays'),
                _payCategory(Icons.event_note_outlined, 'Events'),
                _payCategory(Icons.handshake_outlined, 'Partners'),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _walletAction(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('See all', style: TextStyle(color: AppTheme.primaryTeal, fontSize: 12)),
      ],
    );
  }

  Widget _transactionItem(String title, String amount, String date, Color color) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(Icons.payment, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
    );
  }

  Widget _payCategory(IconData icon, String label) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryTeal),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
