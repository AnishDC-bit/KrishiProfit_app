import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'forgot_password_page.dart';
import 'farmer_home_page.dart';

class LoginPage extends StatefulWidget {
  final String role; // Farmer, Buyer, Admin
  const LoginPage({super.key, required this.role});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fade = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(begin: const Offset(0, .06), end: Offset.zero)
        .chain(CurveTween(curve: Curves.easeOutCubic))
        .animate(_c);
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;

    String roleImage = 'web/icons/farmer.jpg';
    if (widget.role == 'Buyer') roleImage = 'web/icons/buyer.jpg';
    if (widget.role == 'Admin') roleImage = 'web/icons/admin.jpg';

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 10,
        backgroundColor: Colors.green.shade800,
        title: Text("${widget.role} Login"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF1F8E9), Color(0xFFFFF8E1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Card(
                elevation: 16,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26)),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Hero(
                        tag: 'role-image-${widget.role}',
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            roleImage,
                            fit: BoxFit.cover,
                            width: 220,
                            height: 220,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Welcome back, ${widget.role}!',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: Colors.green.shade900,
                                ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 22),
                      FadeTransition(
                        opacity: _fade,
                        child: SlideTransition(
                          position: _slide,
                          child: Column(
                            children: [
                              if (widget.role == 'Farmer') ...[
                                _buildInput(
                                  controller: _name,
                                  label: "Farmer Name",
                                  icon: Icons.person_outline,
                                ),
                                const SizedBox(height: 16),
                              ],
                              _buildInput(
                                controller: _email,
                                label: "Email or Phone",
                                icon: Icons.email_outlined,
                                inputType: TextInputType.emailAddress,
                              ),
                              const SizedBox(height: 16),
                              _buildInput(
                                controller: _pass,
                                label: "Password",
                                icon: Icons.lock_outline,
                                obscure: _obscure,
                                suffix: IconButton(
                                  onPressed: () =>
                                      setState(() => _obscure = !_obscure),
                                  icon: Icon(
                                    _obscure
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 26),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    elevation: 6,
                                    backgroundColor: Colors.green.shade700,
                                  ),
                                  onPressed: _handleLogin,
                                  child: const Text(
                                    "Login",
                                    style: TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                runSpacing: 8,
                                children: [
                                  TextButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).push(_animatedRoute(
                                        ForgotPasswordPage(
                                            defaultContact: _email.text),
                                      ));
                                    },
                                    icon: const Icon(Icons.lock_reset),
                                    label: const Text('Forgot password?'),
                                  ),
                                  if (widget.role == 'Farmer')
                                    TextButton.icon(
                                      onPressed: () {
                                        Navigator.of(context)
                                            .push(_animatedRoute(
                                          SignupPage(role: 'Farmer'),
                                        ));
                                      },
                                      icon: const Icon(Icons.app_registration),
                                      label: const Text('New Farmer? Register'),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(.12),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.all(14.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.info_outline),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          'Enter valid details to continue',
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
    TextInputType inputType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: inputType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.green.shade700),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        filled: true,
        fillColor: Colors.grey.shade100,
        suffixIcon: suffix,
      ),
    );
  }

  void _handleLogin() {
    if ((widget.role != 'Farmer' || _name.text.isNotEmpty) &&
        _email.text.isNotEmpty &&
        _pass.text.isNotEmpty) {
      if (widget.role == 'Farmer') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => FarmerHomePage(
              farmerName: _name.text,
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.role} login coming soon')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter all fields')),
      );
    }
  }
}

Route _animatedRoute(Widget page) => PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 450),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, a, s) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position:
              Tween<Offset>(begin: const Offset(0.05, 0.06), end: Offset.zero)
                  .chain(CurveTween(curve: Curves.easeOutCubic))
                  .animate(a),
          child: page,
        ),
      ),
    );
