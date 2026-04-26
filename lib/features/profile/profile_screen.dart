import 'package:flutter/material.dart';
import '../../../app/routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Vicky Sharma',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text('vicky@example.com', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            _buildProfileOption(Icons.person_outline, 'Edit Profile', () {}),
            _buildProfileOption(Icons.location_on_outlined, 'My Addresses', () {}),
            _buildProfileOption(Icons.history, 'Order History', () {
              Navigator.pushNamed(context, AppRouter.orders);
            }),
            _buildProfileOption(Icons.favorite_border, 'Wishlist', () {}),
            _buildProfileOption(Icons.notifications_none, 'Notifications', () {}),
            _buildProfileOption(Icons.help_outline, 'Help & Support', () {}),
            const Divider(),
            _buildProfileOption(Icons.logout, 'Logout', () {
              Navigator.pushNamedAndRemoveUntil(context, AppRouter.login, (route) => false);
            }, color: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.blue),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}
