import 'package:abc/view/loginscreen.dart';
import 'package:flutter/material.dart';
import "package:google_fonts/google_fonts.dart";

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  //bool _darkModeEnabled = false;
  bool _autoSyncEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
            ),
          ),
        ),
        title: Text(
          'Settings',
          style: GoogleFonts.quicksand(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionTitle('Account Settings'),
          _buildListTile(
            icon: Icons.person,
            title: 'Change Username',
            subtitle: 'Update your username',
            onTap: () {
              // Handle username change
            },
          ),
          _buildListTile(
            icon: Icons.email,
            title: 'Change Email',
            subtitle: 'Update your email address',
            onTap: () {
              // Handle email change
            },
          ),
          _buildGradientDivider(),
          _buildSectionTitle('Notifications'),
          SwitchListTile(
            title: Text(
              'Enable Notifications',
              style: GoogleFonts.quicksand(),
            ),
            subtitle: Text(
              'Receive notifications for updates',
              style: GoogleFonts.quicksand(),
            ),
            value: _notificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          _buildGradientDivider(),
          // _buildSectionTitle('Theme'),
          // SwitchListTile(
          //   title: Text(
          //     'Dark Mode',
          //     style: GoogleFonts.quicksand(),
          //   ),
          //   subtitle: Text(
          //     'Enable dark theme',
          //     style: GoogleFonts.quicksand(),
          //   ),
          //   value: _darkModeEnabled,
          //   onChanged: (bool value) {
          //     setState(() {
          //       _darkModeEnabled = value;
          //     });
          //   },
          // ),
         // _buildGradientDivider(),
          _buildSectionTitle('Sync Settings'),
          SwitchListTile(
            title: Text(
              'Auto Sync',
              style: GoogleFonts.quicksand(),
            ),
            subtitle: Text(
              'Enable automatic syncing of data',
              style: GoogleFonts.quicksand(),
            ),
            value: _autoSyncEnabled,
            onChanged: (bool value) {
              setState(() {
                _autoSyncEnabled = value;
              });
            },
          ),
          _buildGradientDivider(),
          _buildSectionTitle('Privacy'),
          _buildListTile(
            icon: Icons.lock,
            title: 'Change Password',
            subtitle: 'Update your account password',
            onTap: () {
              // Handle password change
            },
          ),
          _buildGradientDivider(),
          _buildSectionTitle('About'),
          _buildListTile(
            icon: Icons.info,
            title: 'App Version',
            subtitle: 'Version 1.0.0',
            onTap: () {
              // Show version details
            },
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
             Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => RentRider()), // Navigate to the login screen
    (route) => false, // Remove all previous routes
  );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: const Color(0xFF4A00E0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Log Out',
              style: GoogleFonts.quicksand(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: GoogleFonts.quicksand(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade800,
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.blue,
          size: 30,
        ),
        title: Text(
          title,
          style: GoogleFonts.quicksand(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.quicksand(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        onTap: onTap,
        trailing: const Icon(Icons.navigate_next),
      ),
    );
  }

  Widget _buildGradientDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        height: 2,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
          ),
        ),
      ),
    );
  }
}
