import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../storage/token_storage.dart';
import '../models/user.dart';

import 'create.dart';
import 'employee_dashboard.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  // ============================================================
  // CONTROLLERS
  // ============================================================

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  // ============================================================
  // VARIABLES
  // ============================================================

  bool _obscurePassword = true;
  bool _isLoading = false;

  // ============================================================
  // COLORS
  // ============================================================

  static const Color backgroundColor = Color.fromARGB(255, 11, 11, 18);

  static const Color cardColor = Color.fromARGB(255, 16, 16, 26);

  static const Color neonColor = Color.fromARGB(255, 0, 210, 255);

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [
              Color.fromARGB(255, 11, 11, 18),
              Color.fromARGB(255, 14, 14, 24),
              Color.fromARGB(255, 7, 7, 12),
            ],
          ),
        ),

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),

              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),

                child: Column(
                  children: [
                    // ==================================================
                    // LOGO
                    // ==================================================
                    _buildLogo(),

                    const SizedBox(height: 32),

                    // ==================================================
                    // TITLE
                    // ==================================================
                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Sign in to your employee account',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.55),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // ==================================================
                    // EMAIL
                    // ==================================================
                    _buildInputField(
                      controller: _emailController,
                      hintText: 'Email Address',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 20),

                    // ==================================================
                    // PASSWORD
                    // ==================================================
                    _buildInputField(
                      controller: _passwordController,
                      hintText: 'Password',
                      icon: Icons.lock_outline_rounded,
                      obscureText: _obscurePassword,

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },

                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,

                          color: neonColor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // FORGOT PASSWORD
                    // ==================================================
                    Align(
                      alignment: Alignment.centerRight,

                      child: TextButton(
                        onPressed: () {
                          _showMessage('Forgot password feature coming soon.');
                        },

                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(color: neonColor, fontSize: 13),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // SIGN IN BUTTON
                    // ==================================================
                    _buildSignInButton(),

                    const SizedBox(height: 30),

                    // ==================================================
                    // DIVIDER
                    // ==================================================
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),

                          child: Text(
                            'OR',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withOpacity(0.35),
                            ),
                          ),
                        ),

                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // ==================================================
                    // CREATE ACCOUNT
                    // ==================================================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 13,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (context) => const CreateAccountPage(),
                              ),
                            );
                          },

                          child: const Text(
                            'Create Account',
                            style: TextStyle(
                              color: neonColor,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // LOGO
  // ============================================================

  Widget _buildLogo() {
    return Container(
      width: 82,
      height: 82,

      decoration: BoxDecoration(
        color: cardColor,
        shape: BoxShape.circle,

        boxShadow: [
          const BoxShadow(
            color: Color.fromARGB(255, 4, 4, 7),
            offset: Offset(8, 8),
            blurRadius: 15,
          ),

          BoxShadow(
            color: neonColor.withOpacity(0.30),
            offset: const Offset(-4, -4),
            blurRadius: 18,
          ),
        ],
      ),

      child: const Icon(Icons.groups_rounded, size: 42, color: neonColor),
    );
  }

  // ============================================================
  // INPUT FIELD
  // ============================================================

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,

    bool obscureText = false,

    Widget? suffixIcon,

    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,

        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          const BoxShadow(
            color: Color.fromARGB(255, 3, 3, 6),
            offset: Offset(7, 7),
            blurRadius: 12,
          ),

          const BoxShadow(
            color: Color.fromARGB(255, 35, 35, 48),
            offset: Offset(-5, -5),
            blurRadius: 12,
          ),
        ],
      ),

      child: TextField(
        controller: controller,

        obscureText: obscureText,

        keyboardType: keyboardType,

        style: const TextStyle(color: Colors.white, fontSize: 14),

        cursorColor: neonColor,

        decoration: InputDecoration(
          hintText: hintText,

          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.35),
            fontSize: 14,
          ),

          prefixIcon: Icon(icon, color: neonColor, size: 21),

          suffixIcon: suffixIcon,

          border: InputBorder.none,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // SIGN IN BUTTON
  // ============================================================

  Widget _buildSignInButton() {
    return GestureDetector(
      onTap: _isLoading ? null : _login,

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),

        width: double.infinity,
        height: 58,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),

          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 155, 190),
              Color.fromARGB(255, 0, 210, 255),
            ],
          ),

          boxShadow: [
            BoxShadow(
              color: neonColor.withOpacity(0.45),
              blurRadius: 20,
              spreadRadius: 1,
            ),

            const BoxShadow(
              color: Color.fromARGB(255, 3, 3, 6),
              offset: Offset(6, 6),
              blurRadius: 12,
            ),
          ],
        ),

        child: Center(
          child: _isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,

                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,

                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text(
                  'SIGN IN',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
        ),
      ),
    );
  }

  // ============================================================
  // LOGIN
  // ============================================================

  Future<void> _login() async {
    final String email = _emailController.text.trim();

    final String password = _passwordController.text;

    // ==========================================================
    // VALIDATION
    // ==========================================================

    if (email.isEmpty) {
      _showMessage('Please enter your email address.');

      return;
    }

    if (password.isEmpty) {
      _showMessage('Please enter your password.');

      return;
    }

    // ==========================================================
    // START LOADING
    // ==========================================================

    setState(() {
      _isLoading = true;
    });

    try {
      // ========================================================
      // CALL LARAVEL API
      // ========================================================

      final result = await AuthService.login(email: email, password: password);

      // ========================================================
      // LOGIN SUCCESS
      // ========================================================

      if (result['success'] == true) {
        final String token = result['token'];

        final Map<String, dynamic> userData = Map<String, dynamic>.from(
          result['user'],
        );

        // ======================================================
        // CREATE USER OBJECT
        // ======================================================

        final User user = User.fromJson(userData);

        // ======================================================
        // SAVE TOKEN
        // ======================================================

        await TokenStorage.saveToken(token);

        if (!mounted) return;

        // ======================================================
        // ROLE BASED NAVIGATION
        // ======================================================

        if (user.isEmployee) {
          Navigator.pushReplacement(
            context,

            MaterialPageRoute(
              builder: (context) => EmployeeDashboard(
                employeeName: user.name,
                employeeEmail: user.email,
              ),
            ),
          );

          return;
        }

        // ======================================================
        // OTHER ROLES - TEMPORARY
        // ======================================================

        if (user.isManager) {
          _showMessage('Manager dashboard is coming soon.');

          return;
        }

        if (user.isAdmin) {
          _showMessage('Admin dashboard is coming soon.');

          return;
        }

        // ======================================================
        // UNKNOWN ROLE
        // ======================================================

        _showMessage('Unknown user role: ${user.role}');
      } else {
        // ======================================================
        // LOGIN FAILED
        // ======================================================

        if (!mounted) return;

        _showMessage(
          result['message'] ?? 'Login failed. Please check your credentials.',
        );
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage('Something went wrong. Please try again.');

      debugPrint('Login error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),

        backgroundColor: const Color.fromARGB(255, 20, 20, 30),

        behavior: SnackBarBehavior.floating,

        margin: const EdgeInsets.all(16),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),

          side: BorderSide(color: neonColor.withOpacity(0.25)),
        ),

        duration: const Duration(seconds: 3),
      ),
    );
  }
}
