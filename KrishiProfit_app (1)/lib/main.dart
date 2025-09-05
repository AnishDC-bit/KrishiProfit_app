import 'package:flutter/material.dart';
import 'dart:ui';

import 'login_page.dart';
import 'buyer_login_page.dart';
import 'admin_login_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "AI Waste-to-Profit",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorSchemeSeed: Colors.lime,
      ),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: RoleSelectionPage(
        isDark: _isDark,
        onThemeToggle: () => setState(() => _isDark = !_isDark),
      ),
    );
  }
}

class RoleSelectionPage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onThemeToggle;

  const RoleSelectionPage({
    required this.isDark,
    required this.onThemeToggle,
    super.key,
  });

  static final _roles = [
    _RoleData('Farmer', Icons.grass, 'Sell crop residues & agri‑waste'),
    _RoleData('Buyer', Icons.shopping_cart, 'Discover biomass & agri inputs'),
    _RoleData('Admin', Icons.admin_panel_settings, 'Review users & reports'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🌱 KRISHIPROFIT"),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.wb_sunny : Icons.nightlight_round),
            onPressed: onThemeToggle,
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // ✅ Background image for light mode
          if (!isDark)
            Positioned.fill(
              child: Image.asset(
                'web/icons/bg1.jpeg', // ✅ Relative path for web folder
                fit: BoxFit.cover,
              ),
            ),

          // ✅ Subtle overlay (adjusts by theme)
          Positioned.fill(
            child: Container(
              color: isDark
                  ? Colors.black.withOpacity(0.7)
                  : Colors.white.withOpacity(0.15),
            ),
          ),

          // ✅ Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Text(
                  "Choose your role to continue",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _roles.length,
                    itemBuilder: (context, i) {
                      final r = _roles[i];
                      return _GlassRoleCard(
                        data: r,
                        isDark: isDark,
                        onTap: () {
                          Widget page;
                          switch (r.title) {
                            case 'Farmer':
                              page = LoginPage(role: r.title);
                              break;
                            case 'Buyer':
                              page = const BuyerLoginPage();
                              break;
                            default:
                              page = const AdminLoginPage();
                          }
                          Navigator.of(context).push(_animatedRoute(page));
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleData {
  final String title;
  final IconData icon;
  final String subtitle;
  _RoleData(this.title, this.icon, this.subtitle);
}

class _GlassRoleCard extends StatelessWidget {
  final _RoleData data;
  final bool isDark;
  final VoidCallback onTap;

  const _GlassRoleCard({
    required this.data,
    required this.isDark,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor =
        isDark ? Colors.white.withOpacity(0.15) : Colors.white.withOpacity(0.6);
    final textColor = isDark ? Colors.white : Colors.black87;
    final subtitleColor = isDark ? Colors.white70 : Colors.black54;
    final iconColor = isDark ? Colors.white : Colors.green.shade900;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: 120,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(20),
              border:
                  Border.all(color: Colors.white.withOpacity(0.4), width: 1.2),
            ),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Row(
                children: [
                  Icon(data.icon, size: 48, color: iconColor),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          data.subtitle,
                          style: TextStyle(
                            fontSize: 16,
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: iconColor),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

PageRouteBuilder _animatedRoute(Widget page) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 600),
    pageBuilder: (context, animation, _) => page,
    transitionsBuilder: (context, animation, _, child) {
      final offsetTween = Tween(begin: const Offset(0, 1), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic));
      return SlideTransition(
        position: animation.drive(offsetTween),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}
