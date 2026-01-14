import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import 'wallet_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(userRoleProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Header
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=2080&auto=format&fit=crop'),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.verified, color: Colors.blue, size: 30),
                )
              ],
            ),
            const SizedBox(height: 16),
            const Text('Alex Johnson', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('$role • Member since 2023', style: const TextStyle(color: Colors.grey)),
            
            const SizedBox(height: 24),
            
            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _statItem('4.9', 'Rating'),
                _divider(),
                _statItem('12', 'Stays'),
                _divider(),
                _statItem('8', 'Events'),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Menu Items
            _menuTile(Icons.account_balance_wallet_outlined, 'Travel Wallet', () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const WalletScreen()));
            }),
            _menuTile(Icons.favorite_outline, 'Wishlist', () {}),
            _menuTile(Icons.security_outlined, 'Trust & Safety', () {}),
            _menuTile(Icons.notifications_outlined, 'Notifications', () {}),
            _menuTile(Icons.language_outlined, 'Language', () {}),
            _menuTile(Icons.help_outline, 'Help Support', () {}),
            
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/auth'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Logout'),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _divider() {
    return Container(height: 30, width: 1, color: Colors.grey.shade300);
  }

  Widget _menuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppTheme.primaryTeal),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, size: 18),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
    );
  }
}
