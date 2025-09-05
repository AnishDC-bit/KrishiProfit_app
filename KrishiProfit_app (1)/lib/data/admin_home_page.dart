import 'package:flutter/material.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.deepPurple;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F2F7),
      appBar: AppBar(
        backgroundColor: themeColor,
        title: const Text('Welcome, Admin 👋'),
        centerTitle: true,
        elevation: 5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('📊 Dashboard Stats'),
            _buildDashboardStats(themeColor),
            const SizedBox(height: 20),
            _buildSectionTitle('👥 Manage Users'),
            _buildCard(
              themeColor,
              icon: Icons.group,
              title: 'View & Manage All Users',
              subtitle: 'Buyers & Farmers',
              onTap: () => _showSnack(context, 'Navigating to Manage Users'),
            ),
            const SizedBox(height: 16),
            _buildSectionTitle('🌾 Manage Products'),
            _buildCard(
              themeColor,
              icon: Icons.verified,
              title: 'Approve Product Listings',
              subtitle: 'Pending approvals from farmers',
              onTap: () =>
                  _showSnack(context, 'Navigating to Product Management'),
            ),
            const SizedBox(height: 16),
            _buildSectionTitle('🔔 Notifications'),
            _buildCard(
              themeColor,
              icon: Icons.notifications_active,
              title: 'View Alerts & Reports',
              subtitle: 'Complaints, system updates',
              onTap: () => _showSnack(context, 'Opening Notifications'),
            ),
            const SizedBox(height: 16),
            _buildSectionTitle('👤 Profile & Settings'),
            _buildCard(
              themeColor,
              icon: Icons.settings,
              title: 'Account Settings',
              subtitle: 'Change password, profile info',
              onTap: () => _showSnack(context, 'Opening Profile Settings'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildDashboardStats(Color color) {
    final stats = [
      {'label': 'Buyers', 'value': '120', 'icon': Icons.shopping_bag},
      {'label': 'Farmers', 'value': '85', 'icon': Icons.agriculture},
      {
        'label': 'Pending Approvals',
        'value': '7',
        'icon': Icons.pending_actions
      },
      {'label': 'Transactions', 'value': '240', 'icon': Icons.payment},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: stats.map((item) {
        return Container(
          width: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(item['icon'] as IconData, size: 30, color: color),
              const SizedBox(height: 8),
              Text(
                item['value'] as String,
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: color),
              ),
              const SizedBox(height: 4),
              Text(
                item['label'] as String,
                style: const TextStyle(color: Colors.black54),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCard(Color color,
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
