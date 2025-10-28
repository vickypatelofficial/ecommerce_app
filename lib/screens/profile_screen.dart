// screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_network_image.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Dummy User Data
  static final Map<String, String> user = {
    "name": "Vicky Patel",
    "mobile": "+91 9999999999",
    "image":
        "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80",
  };

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primaryColor,
        // centerTitle: true,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notifications")),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Header
          _buildProfileHeader(screenWidth),

          const SizedBox(height: 24),

          // Menu Items
          _buildMenuItem(
            icon: Icons.person_outline,
            title: "Edit Profile",
            onTap: () => _showSnack(context, "Edit Profile"),
          ),
          _buildMenuItem(
            icon: Icons.lock_outline,
            title: "Change Password",
            onTap: () => _showSnack(context, "Change Password"),
          ),
          _buildMenuItem(
            icon: Icons.location_on_outlined,
            title: "My Address",
            onTap: () => _showSnack(context, "My Address"),
          ),
          _buildMenuItem(
            icon: Icons.info_outline,
            title: "App Information",
            onTap: () => _showSnack(context, "App Info"),
          ),
          _buildMenuItem(
            icon: Icons.language,
            title: "Language",
            onTap: () => _showSnack(context, "Language"),
          ),
          _buildMenuItem(
            icon: Icons.shopping_bag_outlined,
            title: "My Orders",
            onTap: () => _showSnack(context, "My Orders"),
          ),
          _buildMenuItem(
            icon: Icons.favorite_border,
            title: "Favorite Items",
            onTap: () => _showSnack(context, "Favorites"),
          ),
          const Divider(height: 32),
          _buildMenuItem(
            icon: Icons.logout,
            title: "Logout",
            color: Colors.red,
            onTap: () => _showLogoutDialog(context),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(double screenWidth) {
    return Row(
      children: [
        CircleAvatar(
          radius: screenWidth * 0.08,
          backgroundColor: AppColors.primaryColor.withOpacity(0.2),
          child: ClipOval(
            child: CustomNetworkImage(
              imageUrl: user["image"]!,
              width: screenWidth * 0.16,
              height: screenWidth * 0.16,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user["name"]!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              user["mobile"]!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    Color? color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 22, color: color ?? AppColors.primaryColor),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  // SnackBar Helper
  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Logout Dialog
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Logged out successfully")),
              );
            },
            child: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
