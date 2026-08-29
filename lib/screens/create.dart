import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../storage/token_storage.dart';
import '../models/user.dart';

import 'employee_dashboard.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  // ============================================================
  // CONTROLLERS
  // ============================================================

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // ============================================================
  // VARIABLES
  // ============================================================

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 25),

            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),

                child: Column(
                  children: [
                    // ==================================================
                    // BACK BUTTON
                    // ==================================================
                    Align(
                      alignment: Alignment.centerLeft,

                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: neonColor,
                          size: 21,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // LOGO
                    // ==================================================
                    _buildLogo(),

                    const SizedBox(height: 28),

                    // ==================================================
                    // TITLE
                    // ==================================================
                    const Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Create your employee account',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.55),
                      ),
                    ),

                    const SizedBox(height: 35),

                    // ==================================================
                    // NAME
                    // ==================================================
                    _buildInputField(
                      controller: _nameController,
                      hintText: 'Full Name',
                      icon: Icons.person_outline_rounded,
                      keyboardType: TextInputType.name,
                    ),

                    const SizedBox(height: 18),

                    // ==================================================
                    // EMAIL
                    // ==================================================
                    _buildInputField(
                      controller: _emailController,
                      hintText: 'Email Address',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 18),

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

                    const SizedBox(height: 18),

                    // ==================================================
                    // CONFIRM PASSWORD
                    // ==================================================
                    _buildInputField(
                      controller: _confirmPasswordController,
                      hintText: 'Confirm Password',
                      icon: Icons.lock_reset_outlined,
                      obscureText: _obscureConfirmPassword,

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },

                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: neonColor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ==================================================
                    // CREATE ACCOUNT BUTTON
                    // ==================================================
                    _buildCreateButton(),

                    const SizedBox(height: 28),

                    // ==================================================
                    // SIGN IN
                    // ==================================================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Text(
                          'Already have an account? ',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 13,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },

                          child: const Text(
                            'Sign In',
                            style: TextStyle(
                              color: neonColor,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),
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
      width: 78,
      height: 78,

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

      child: const Icon(
        Icons.person_add_alt_1_rounded,
        size: 38,
        color: neonColor,
      ),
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
  // CREATE ACCOUNT BUTTON
  // ============================================================

  Widget _buildCreateButton() {
    return GestureDetector(
      onTap: _isLoading ? null : _createAccount,

      child: Container(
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
                  'CREATE ACCOUNT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
        ),
      ),
    );
  }

  // ============================================================
  // CREATE ACCOUNT
  // ============================================================

  Future<void> _createAccount() async {
    final String name = _nameController.text.trim();

    final String email = _emailController.text.trim();

    final String password = _passwordController.text;

    final String confirmPassword = _confirmPasswordController.text;

    // ==========================================================
    // VALIDATION
    // ==========================================================

    if (name.isEmpty) {
      _showMessage('Please enter your full name.');
      return;
    }

    if (email.isEmpty) {
      _showMessage('Please enter your email address.');
      return;
    }

    if (!_isValidEmail(email)) {
      _showMessage('Please enter a valid email address.');
      return;
    }

    if (password.isEmpty) {
      _showMessage('Please enter a password.');
      return;
    }

    if (password.length < 8) {
      _showMessage('Password must be at least 8 characters.');
      return;
    }

    if (confirmPassword.isEmpty) {
      _showMessage('Please confirm your password.');
      return;
    }

    if (password != confirmPassword) {
      _showMessage('Passwords do not match.');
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
      // CALL LARAVEL REGISTER API
      // ========================================================

      final result = await AuthService.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: confirmPassword,
      );

      // ========================================================
      // REGISTRATION SUCCESS
      // ========================================================

      if (result['success'] == true) {
        // ======================================================
        // CHECK TOKEN
        // ======================================================

        final String? token = result['token']?.toString();

        final dynamic userResponse = result['user'];

        if (token != null && token.isNotEmpty) {
          await TokenStorage.saveToken(token);
        }

        // ======================================================
        // CREATE USER
        // ======================================================

        if (userResponse != null) {
          final User user = User.fromJson(
            Map<String, dynamic>.from(userResponse),
          );

          if (!mounted) return;

          // ==================================================
          // EMPLOYEE
          // ==================================================

          if (user.isEmployee) {
            Navigator.pushAndRemoveUntil(
              context,

              MaterialPageRoute(
                builder: (context) => EmployeeDashboard(
                  employeeName: user.name,
                  employeeEmail: user.email,
                ),
              ),

              (route) => false,
            );

            return;
          }

          // ==================================================
          // OTHER ROLES
          // ==================================================

          _showMessage(
            'Account created successfully. '
            'Dashboard for ${user.role} is coming soon.',
          );

          return;
        }

        // ======================================================
        // REGISTRATION SUCCESS WITHOUT USER
        // ======================================================

        if (!mounted) return;

        _showMessage(result['message'] ?? 'Account created successfully.');

        Navigator.pop(context);
      } else {
        // ======================================================
        // REGISTRATION FAILED
        // ======================================================

        if (!mounted) return;

        _showMessage(result['message'] ?? 'Account creation failed.');
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage('Something went wrong. Please try again.');

      debugPrint('Registration error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // ============================================================
  // EMAIL VALIDATION
  // ============================================================

  bool _isValidEmail(String email) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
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
