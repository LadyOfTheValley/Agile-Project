import 'package:flutter/material.dart';

void main() {
  runApp(const KindredExchangeApp());
}

class KindredExchangeApp extends StatelessWidget {
  const KindredExchangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kindred Exchange',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: const Color(0xFFF5F0E8),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D5A27)),
        useMaterial3: true,
      ),
      home: const SignupScreen(),
    );
  }
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreedToTerms = false;
  int _selectedTab = 0; // 0 = JOIN, 1 = SIGN IN

  static const Color _darkGreen = Color(0xFF2D5A27);
  static const Color _warmCream = Color(0xFFF5F0E8);
  static const Color _pinkAccent = Color(0xFFF5E6E0);
  static const Color _terracotta = Color(0xFFD4734A);
  static const Color _inputBg = Color(0xFFEAE8E3);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMid = Color(0xFF6B6B6B);
  static const Color _badgeBg = Color(0xFFE8EEE6);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _warmCream,
      body: Stack(
        children: [
          // Background pink blob bottom right
          Positioned(
            bottom: 60,
            right: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _pinkAccent.withOpacity(0.5),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.maybePop(context),
                        child: const Icon(
                          Icons.arrow_back,
                          color: _darkGreen,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Kindred Exchange',
                        style: TextStyle(
                          color: _darkGreen,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),

                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // Big headline
                        RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: 'Join',
                                style: TextStyle(
                                  color: _textDark,
                                  fontSize: 48,
                                  fontWeight: FontWeight.w800,
                                  fontStyle: FontStyle.italic,
                                  letterSpacing: -1.5,
                                  height: 1.05,
                                ),
                              ),
                              TextSpan(
                                text: ' the\nExchange',
                                style: TextStyle(
                                  color: _textDark,
                                  fontSize: 48,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1.5,
                                  height: 1.05,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Subtitle
                        const Text(
                          'Be part of a community dedicated to sustainable living. We believe in circulating goods to reduce waste and strengthen neighborly bonds.',
                          style: TextStyle(
                            color: _textMid,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.55,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Trust badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: _badgeBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.shield_outlined,
                                color: _darkGreen,
                                size: 14,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'TRUSTED BY 2,000+ NEIGHBORS',
                                style: TextStyle(
                                  color: _darkGreen,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Form card
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Full Name
                              _buildLabel('FULL NAME'),
                              const SizedBox(height: 8),
                              _buildTextField(
                                controller: _nameController,
                                hint: 'Jane Doe',
                                keyboardType: TextInputType.name,
                                suffixIcon: const Icon(
                                  Icons.person_outline,
                                  color: _textMid,
                                  size: 18,
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Email Address
                              _buildLabel('EMAIL ADDRESS'),
                              const SizedBox(height: 8),
                              _buildTextField(
                                controller: _emailController,
                                hint: 'jane@example.com',
                                keyboardType: TextInputType.emailAddress,
                                suffixIcon: const Icon(
                                  Icons.mail_outline,
                                  color: _textMid,
                                  size: 18,
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Password
                              _buildLabel('PASSWORD'),
                              const SizedBox(height: 8),
                              _buildTextField(
                                controller: _passwordController,
                                hint: '',
                                obscure: _obscurePassword,
                                suffixIcon: GestureDetector(
                                  onTap: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  child: Icon(
                                    _obscurePassword
                                        ? Icons.lock_outline
                                        : Icons.lock_open_outlined,
                                    color: _textMid,
                                    size: 18,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // Terms checkbox
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: Checkbox(
                                      value: _agreedToTerms,
                                      onChanged: (v) => setState(
                                        () => _agreedToTerms = v ?? false,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      activeColor: _darkGreen,
                                      side: const BorderSide(
                                        color: Color(0xFFCCCCCC),
                                        width: 1.5,
                                      ),
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        style: const TextStyle(
                                          color: _textMid,
                                          fontSize: 13,
                                          height: 1.5,
                                        ),
                                        children: [
                                          const TextSpan(text: 'I agree to the '),
                                          WidgetSpan(
                                            child: GestureDetector(
                                              onTap: () {},
                                              child: const Text(
                                                'Terms of Service',
                                                style: TextStyle(
                                                  color: _darkGreen,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const TextSpan(
                                            text:
                                                ' and acknowledge our mission to reduce waste through community sharing.',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 24),

                              // Create Account button
                              SizedBox(
                                width: double.infinity,
                                height: 52,
                                child: ElevatedButton(
                                  onPressed: _agreedToTerms ? () {} : null,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _darkGreen,
                                    disabledBackgroundColor:
                                        _darkGreen.withOpacity(0.5),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Text(
                                        'Create Account',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.1,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.arrow_forward,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 22),

                              // Sign In link
                              Center(
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    text: 'Already part of the exchange?  ',
                                    style: const TextStyle(
                                      color: _textMid,
                                      fontSize: 13,
                                    ),
                                    children: [
                                      WidgetSpan(
                                        child: GestureDetector(
                                          onTap: () {},
                                          child: const Text(
                                            'Sign\nIn',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: _terracotta,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                            ),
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

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Bottom nav bar
                Container(
                  height: 72,
                  color: Colors.white,
                  child: Row(
                    children: [
                      // JOIN tab (active)
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedTab = 0),
                          child: Center(
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: const BoxDecoration(
                                color: _darkGreen,
                                shape: BoxShape.circle,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.person_add_outlined,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'JOIN',
                                    style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // SIGN IN tab
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedTab = 1),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.login_rounded,
                                color: _selectedTab == 1
                                    ? _darkGreen
                                    : _textMid,
                                size: 22,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'SIGN IN',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.8,
                                  color: _selectedTab == 1
                                      ? _darkGreen
                                      : _textMid,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: _textDark,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontSize: 15,
        color: _textDark,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFFAAAAAA),
          fontSize: 15,
        ),
        filled: true,
        fillColor: _inputBg,
        suffixIcon: suffixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(right: 12),
                child: suffixIcon,
              )
            : null,
        suffixIconConstraints: const BoxConstraints(
          minWidth: 40,
          minHeight: 40,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _darkGreen,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}